# elite
import speech_recognition as sr
import pyttsx3, pywhatkit

name = "Alice"
listener = sr.Recognizer()
engine = pyttsx3.init()

voices = engine.getProperty('voices')
engine.setProperty('voice', voices[0].id)

def talk(text):
    engine.say(text)
    engine.runAndWait()

def listen():
    try:
        with sr.Microphone() as sourse:
            print("Escuchando...")
            pc = listener.listen(sourse)
            rec = listener.recognize_google_cloud(pc)
            rec = rec.lower()
            if name in rec:
                rec = rec.replace(name, '')
        
    except:
     pass
    return rec

def run_Alice():
    rec = listen()
    if 'reproduce' in rec:
        music = rec.replace('reproce', '')
        print("Reproduciendo " + music)
        talk("Reproduciendo " + music)
        pywhatkit.playonyt(music)

 
if __name__ == '__main__':
    run_Alice()
