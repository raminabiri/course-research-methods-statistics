def validate(record):
    for arm in ("treatment","control"):
        a=record[arm]
        e,n=a["events"],a["total"]
        if type(e) is not int or type(n) is not int or not 0<=e<=n or n<=0:
            raise ValueError("Invalid arm counts")
    if not record.get("source_quote") or not record.get("locator"):
        raise ValueError("Missing provenance")
    if record.get("human_approved") is not True:
        raise ValueError("Human approval required")
    return record
if __name__=="__main__":
    valid={"treatment":{"events":10,"total":100},"control":{"events":20,"total":100},"source_quote":"10/100 versus 20/100","locator":"Synthetic table 1","human_approved":True}
    validate(valid)
    try:
        validate(dict(valid,treatment={"events":101,"total":100}))
    except ValueError:
        print("Invalid count rejected")
    else:
        raise AssertionError("Invalid count accepted")
