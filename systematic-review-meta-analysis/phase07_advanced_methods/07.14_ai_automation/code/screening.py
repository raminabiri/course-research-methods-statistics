import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.pipeline import make_pipeline
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import confusion_matrix, classification_report
d=pd.read_csv("data/screening_synthetic.csv")
assert d.study.is_unique
train,test=train_test_split(d,test_size=1/3,stratify=d.label,random_state=714)
m=make_pipeline(TfidfVectorizer(ngram_range=(1,2)),LogisticRegression(class_weight="balanced",max_iter=2000))
m.fit(train.text,train.label)
pred=m.predict(test.text)
print(confusion_matrix(test.label,pred,labels=[0,1]))
print(classification_report(test.label,pred,zero_division=0))
print("Toy example only; not external validation.")
