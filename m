Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798340881;
	b=WDbL20fcZPohWc0EYbZehSqfvL30NTu9ESwKcQJCgCkZNatgVpmBstqyRhJiM7ve8LAx
	 8HORH+S/ZwI0MSeS5+0eCCT0WnqGVTvZBLHxHl891gMGBSolTl4c+y244fK2A/p9w5flK
	 8YOEYmWp2KfRUcfEMvRsym6sHBiQlGYqLlrn6R8YJIv8FAyw0JDkvSrhhDBWJ2Xx4MRWi
	 iLfNFdCW406ObgVD17lDIq9W00QNMd7//9gBy+9nfPw3ed3IL4nlmUC+snlndnFJpS5dM
	 d7bUBAl9X+WT6DJbKPz4S3koj3Ccfl5Id+IHqE0zZWrv+Uyxod1U+Or3w/c9vO4XKlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PkGRs3ttZYPItwDwyETOFh3lS3BYIplaCSyB8LfCJnA=;
	b=qsyatt/CEddAjLGKkPPzAIouK+EVEuNfmPlmB3Jk8Umkfqd/0NvG/pMUpv7M55EIX5VF
	 8qIqMuCGHr1u+SygBiUpmeUX3Cx8TMQ0Zr1RfUpTG4V9N74TuneXi7y5cUHtEUE20agOH
	 vRyfIa69ZUSSl2FldooxMIQBiaNBgaWcAthh/HtHjkPFGYHwwQ2//LPG1WZRJWocGUSwy
	 1SWMuflguZAQec1exxhpUmrMIVe0TTOiEf6gV9aob7Sk0JywlMMBQRpohpkL9kWJKsbuM
	 5CoSHhoNeA1O59L5q4acKd+AcXIO4kqDj9t1H096YwASrHE8V9GAVtDLBELlkmsYKmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wizVY2gU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860D8606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 03:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wizVY2gU
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820cdfc952so3891687d50.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 19:08:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798340879; cv=none;
        d=google.com; s=arc-20260327;
        b=QrU1it38qIsT5BSvD7dvoj/stJhMSEUvIPvK6KBI6UF2UVKYdoeU9c4nGJAd11+Aqz
         NrDn4w1y3p9vzAt+uFSMxpU8RwS9fZF2+ATTDlYCf1SI6hn1NQtla6IMz8vF/hvMh/fz
         zpU3Rt/41rA9hq31hfBI2WpzZKjCvAolt7fBamDCFLrprgGeDFt/AG/0wVDVdk2aXebP
         tali1jwzzpms5tZ4rJ0Y2J3Wbf/RP8LWTA3m9iZV1dXIrz7jqgacSMySnkatd/52/Oks
         K1YuO+bo13OI487Hi4tYFgJMtFLI8a2MxoZINq9KVsltXsJwgUncSekfM0KZmfZ042vS
         dFkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PkGRs3ttZYPItwDwyETOFh3lS3BYIplaCSyB8LfCJnA=;
        fh=UUELw6Ci4T8/gdg8qjiOLadVLgC5vRifGlMxsejYaBQ=;
        b=GHPtoju2tl7/Yt/gPwk84/fErXfLoadtypalTZRP57jqyQO6tn8wag9ZR0N1P2cx7D
         bQxVJvb6LoTOjS4hjk9LOVBKAVZuai7FMHId8H/ClQI9+nJgRnRebYJ7J+yuZqtC3zxl
         87D3ZwF1CgwRl+eNr5o+4lk+HcU0zKDFtbZVHhmpE9CErCQ221GAXr2aaZH2V2mdjAww
         7eklyFduRFvUUbMdfMLZ3BkZJaI2B/5bUylUQVVsfUS7k0caGGV+6bz/evVQx56GK889
         Ptm32jez1B0ozIpVVmGCwkF5VWio2H2DNoCGvc10HQbgC77m0T68LUEGMmuInfTZRkhZ
         KD4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798340879; x=1798945679; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkGRs3ttZYPItwDwyETOFh3lS3BYIplaCSyB8LfCJnA=;
        b=wizVY2gUGMks3tYqzPEHZetqqnrP8uGDJY9fglcEApLXasQBMlEzrOUh2bxAG+WZAR
         ip7shofGRA4JY64W+KnmidzsYM9TB3mK23QD36dx0N1eQc8VKOsWIf3NKbkDIUXLfmsk
         7CuRJABROmvxKb2JI5IUtogzcQ76uTNG6/gkXRB6iqDup1VITXqmXWp+nIUmE8kXHlIy
         Oq7Xuelp4SRhH9W6DkMapSLGLKrzRcn+ihpkW3arfS9/6QrWEdd2es6MLzOwLe9H4JCn
         O8rGl8GnrvYM4mclWeRcln1/JPzehS25D0ixigEzEBDczQY7YHrmLOiiTuaussdPaq+f
         0EHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340879; x=1798945679;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PkGRs3ttZYPItwDwyETOFh3lS3BYIplaCSyB8LfCJnA=;
        b=svu2KQktV6iCt5O8xxkSx4rFQpg4jwuNKaI2L6NRuNHSZNADL+1AXW/Y40MNcA9YJu
         uA5oyMqNuCJ6GJbY2zqLquLc3BzYge0i14j/xWQC8Z6ugJB8CllVEP/V6MnMF/XtQjTH
         LoPEVg+A1RuJ/TBezaYBiL/RcxcWe81YQgph96weQrnCJdRj95vfQbEE+kyP6oxMWzIg
         +wFCrUJxO6FKb9qDK+BsFWMEbRa2PzoUQRTuFT3EEGgT3fBsQFJ+/PURqLc4r1l5evsL
         3rC/lIaY3sD61bZgpVVObSUnVT2hpA61JDem1YnYAsdYvvY7Hw6X1t6n4Jzt+jSIvM0R
         ZSMg==
X-Gm-Message-State: AB4q+uGxhUpLIESa4Osz6+k3/y4nfTrlxwCEwWyhRV8mZN8PCOqdlP6g
	AxUkDZLOk2brJPuUUh3jYrxeq9Krlg5SHumb0l1SU3BPJSdVDUPcCT5u0c6Qv6RmVjPwInyNvbZ
	q36aLWgJwEmKzLhZhVhFNcR1GEMwOoomMIJrwac01rQ==
X-Gm-Gg: AZFdTZd+qKLRSzrA1dDYfUD3c5iPQu6BX5Wqe0tl+54TqQRYBpyGkxjqDfOdc33fbLn
	JD3ln3lWEJRrmv16GLp8zFxjKt8fGTpn5XKdJuFyFUlroCuziuFqPIRNy+64O6oQXAZdiMlrrWx
	WO86LN2+AfuN5w8tXGRyrmIGFuUVfpCSy70USkDk8MGNnI2aSEOXY+L3JZgfAKMKtueB4g+E9S5
	1OCBmntI0JviaYpM/Srk+PSCaweMXD/NhziXxJjh7KzDWd+VLrlALUwgyGYFb6GepJVXCdO6vIA
	X76Kz0cnBmL69z+augdQJcb0qeIlVINXc2mvWsySyetiHOYzyylRuOlovB9pa4lPfYq6/p62eNl
	21MoLEL9kZAFcR8Ejuzc6OPYY5/x/hVkL2lX2DWtEXVY6AeLC0TEcGYbHfLywIF/0Zbx5KIXKVV
	mkzNpXqi6gg+Yel1uX
X-Received: by 2002:a05:690e:12cb:b0:680:490a:47b with SMTP id
 956f58d0204a3-6820e993777mr4677040d50.15.1798340879563; Sat, 26 Dec 2026
 19:07:59 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260806225237.51411-1-amirabudubai@gmail.com> <20261226090255.30379-1-yoan.dimitrov@gmail.com>
In-Reply-To: <20261226090255.30379-1-yoan.dimitrov@gmail.com>
From: Amir Abudubai <amirabudubai@gmail.com>
Date: Sat, 26 Dec 2026 21:07:48 -0600
X-Gm-Features: Aa3M54pZm9CTlHA6A0gjcuhXSd0-rUz2aRjLa8g8x3tJy7MFdWmBuObqphjFyfU
Message-ID: <CAEzAHR9u-gqVPAm9F7YDQBT0UBO=X06=596-5-AwyDGJHxNLsw@mail.gmail.com>
Subject: Re: [PATCH v3] Bluetooth: l2cap: Create temporary hcon for inbound LE connections
To: Yoan Dimitrov <yoan.dimitrov@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com
Content-Type: text/plain; charset="UTF-8"

I have a WIP you can try. Expanding V3 to central had problems with
the existing conn objects, so this time I changed the pending queue to
hold ACL. I also rolled the existing pending frame queue into it so
there is only 1 buffer to park packets all the way from unknown handle
to connection ready.
https://github.com/Yes-it-was/early_acl_patch
