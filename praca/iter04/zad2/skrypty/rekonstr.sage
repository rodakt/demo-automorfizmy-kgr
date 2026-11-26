for p,rs in [(32003,[27478,21399,9073]),(65521,[56083,46157,7573])]:
    for x in rs:
        try: print(p,x,rational_reconstruction(x,p))
        except Exception as e: print(p,x,'brak')
