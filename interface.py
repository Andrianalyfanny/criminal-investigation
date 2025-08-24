from pyswip import Prolog
import tkinter as tk
from tkinter import ttk, messagebox

prolog = Prolog()
prolog.consult("crime.pl")   

suspects = [s["S"] for s in prolog.query("suspect(S).")]
crimes   = [c["C"] for c in prolog.query("crime_type(C).")]

# Fonction pour vérifier le verdict
def verifier():
    suspect = combo_suspect.get()
    crime   = combo_crime.get()

    if not suspect or not crime:
        messagebox.showwarning("⚠️ Attention", "Choisissez un suspect et un crime.")
        return

    query = f"is_guilty({suspect},{crime})"
    result = list(prolog.query(query))

    if result:
        verdict = f"✅ {suspect} est COUPABLE pour {crime}"
    else:
        verdict = f"❌ {suspect} est NON COUPABLE pour {crime}"

    messagebox.showinfo("Résultat", verdict)


#Interface Tkinter
root = tk.Tk()
root.title("Système Expert - Enquête Criminelle")
root.geometry("400x300")
root.configure(bg="#2c3e50")

style = ttk.Style()
style.theme_use("clam")

style.configure("TLabel", background="#2c3e50", foreground="white", font=("Arial", 12))
style.configure("TCombobox", fieldbackground="white", background="white", font=("Arial", 11))
style.configure("TButton", background="#27ae60", foreground="white", font=("Arial", 12, "bold"))

title = tk.Label(root, text="🔍 Système Expert - Crimes", bg="#2c3e50", fg="white", font=("Arial", 16, "bold"))
title.pack(pady=15)

# Sélecteur de suspect
ttk.Label(root, text="Sélectionnez un suspect :").pack(pady=5)
combo_suspect = ttk.Combobox(root, values=suspects, state="readonly", width=25)
combo_suspect.pack(pady=5)

# Sélecteur de crime
ttk.Label(root, text="Sélectionnez un crime :").pack(pady=5)
combo_crime = ttk.Combobox(root, values=crimes, state="readonly", width=25)
combo_crime.pack(pady=5)

btn = ttk.Button(root, text="Vérifier le verdict", command=verifier)
btn.pack(pady=20)

root.mainloop()
