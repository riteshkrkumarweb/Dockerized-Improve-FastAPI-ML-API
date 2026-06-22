from fastapi import FastAPI
from fastapi.responses import JSONResponse
from schema.user_input import UserInput
from model.predict import predict_output ,model
from schema.prediction_output_validation import PredictionResponse


app = FastAPI()
MODEl_VERSION = '1.0.0'

# for human 
@app.get('/')
def home():
    return {'message':'Insurence premium prediction'}

# Mahcine readable so machine like AWS kubernet  and ... like cloud services go to this url and check that the status is Ok and version and model loded like things not so it is also necessary endpoint execept home 
@app.get('/health')
def health_check():
    return {
        'status':'OK',
        'version': MODEl_VERSION, # This is done automactically by the MLflow 
        'model_loded': model is not None 
    }


# Endpoint
@app.post('/predict',response_model=PredictionResponse)
def predict_user(data:UserInput):
    
        User_Input = {
        'bmi': data.bmi,
        'age_group' : data.age_group,
        'lifestyle_risk': data.lifestyle_risk,
        'city_tier': data.city_tier,
        'income_lpa': data.income_lpa,
        'occupation': data.occupation
    }
        try:
             
            prediction = predict_output(User_Input)

            return JSONResponse(status_code=200,content={'response': prediction})
        
        except Exception as e :
             
            return JSONResponse(status_code=500,content=str(e))
        

