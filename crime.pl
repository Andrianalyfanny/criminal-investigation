% --- Types de crime ---
crime_type(assassinat).
crime_type(vol).
crime_type(escroquerie).

% --- Faits : suspects ---
suspect(john).
suspect(mary).
suspect(alice).
suspect(bruno).
suspect(sophie).

% --- Faits : mobiles ---
has_motive(john, vol).
has_motive(mary, assassinat).
has_motive(alice, escroquerie).

% --- Faits : présence sur la scène du crime ---
was_near_crime_scene(john, vol).
was_near_crime_scene(mary, assassinat).

% --- Faits : empreintes sur l'arme ---
has_fingerprint_on_weapon(john, vol).
has_fingerprint_on_weapon(mary, assassinat).

% --- Faits : témoins oculaires ---
eyewitness_identification(mary, assassinat).

% --- Faits : transactions suspectes ---
has_bank_transaction(alice, escroquerie).
has_bank_transaction(bruno, escroquerie).

% --- Faits : fausse identité ---
owns_fake_identity(sophie, escroquerie).

% --- Règles ---

% Vol : coupable si mobile + présent sur les lieux + empreintes sur l’arme
is_guilty(Suspect, vol) :-
    has_motive(Suspect, vol),
    was_near_crime_scene(Suspect, vol),
    has_fingerprint_on_weapon(Suspect, vol).

% Assassinat : idem mais possibilité témoin oculaire
is_guilty(Suspect, assassinat) :-
    has_motive(Suspect, assassinat),
    was_near_crime_scene(Suspect, assassinat),
    (   has_fingerprint_on_weapon(Suspect, assassinat)
    ;   eyewitness_identification(Suspect, assassinat)
    ).

% Escroquerie : coupable si transaction suspecte OU fausse identité
is_guilty(Suspect, escroquerie) :-
    (   has_bank_transaction(Suspect, escroquerie)
    ;   owns_fake_identity(Suspect, escroquerie)
    ).

% --- Programme principal ---
main :-
    writeln('Entrez un fait sous la forme : crime(nom, type).'),
    current_input(Input),
    read(Input, crime(Suspect, CrimeType)),
    (   is_guilty(Suspect, CrimeType) ->
        writeln('=> Résultat : coupable')
    ;   writeln('=> Résultat : non coupable')
    ).
