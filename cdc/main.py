import torch
from transformers import CamembertForSequenceClassification, CamembertTokenizer

# Chargement du modèle et de son tokenizer
model_name = "camembert-base"
tokenizer = CamembertTokenizer.from_pretrained(model_name)
model = CamembertForSequenceClassification.from_pretrained(model_name)

# Définition d'une fonction pour analyser la toxicité
def analyse_toxicite(texte):
    # Prétraitement du texte (conversion en texte unique, tokenisation, etc.)
    inputs = tokenizer.encode_plus(
        [texte],
        max_length=512,
        padding="max_length",
        truncation=True,
        return_attention_mask=True,
        return_tensors='pt'
    )

    # Avancement du modèle
    outputs = model(inputs['input_ids'], 
attention_mask=inputs['attention_mask'])

    # Extrait la réponse de classification (classification de toxicité)
    _, predict_class = torch.max(outputs.logits, dim=1)

    # Récupère le label correspondant à la réponse de classification
    label = torch.argmax(outputs.logits, dim=1)

    return {
        'label': label.item(),  # 0 pour non-toxic, 1 pour toxic
        'prediction_class': predict_class.item()  # classe de toxicité
    }

# Utilisation de la fonction d'analyse de toxicité
texte = "Ceci est un texte non toxique."
resultat = analyse_toxicite(texte)

print(f"Label : {resultat['label']}")
print(f"Prediction de classe : {resultat['prediction_class']}")

# Exemple d'utilisation pour détecter la toxicité dans plusieurs textes
textes = ["Ceci est un texte toxique.", "Ceci est un texte non toxique."]
for texte in textes:
    resultat = analyse_toxicite(texte)
    print(f"Texte : {texte}")
    print(resultat)
