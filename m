Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955134;
	b=jHlAhdGjnh+cr+k6Fb2aRHkdukMp2A1iXCV3SNYZIdvDYD8rGKuHdlw7gPICarINiasI
	 eoHpD+nH4pFhA2UAUGv1bbYXl3AghOnAtyhzPXNkDtYkvaF+I3DKsag3SAiaUUV0eHx/b
	 B2EQqt/0yJPOLX/v0nOQJn8auIayJGVuycD3B5ilKCZijouQejm8un41aBiKHW4M5m2jL
	 g58Rn2PG/euleoTtB95+cxwYHlEVGmXY1iOtDkneOfNDWyCR1KY9gB3+WV/GXxdo8EHdM
	 H5ntuLCtnmM8LieMr/3fQxC7EgQL5Q88l147sVR1nEPss1cdfDZcS03gL9H2/UQ2KoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=IOAlm8KQklwXwx+FUI+61A6XNHgxmLoWkMa2xiahnok=;
	b=2MZmMP4yv5R8OUVdOkc5hK4JLlqIQixIqRxfeLPM96YP5W81vAlMPHgvgdLU04tJE+WG
	 y5KavCFbKk9XtaR0cBNG8Vbj3EoQegbWixDeW/QbHTwgBrGS6h4qr6N4WoYnMfPDcRCa6
	 ExVymwNu/j1cjZmWW3QbcjaqPfBDCiqE/FL2nWTQk1ZgNbFvg6D2n4tcUjD5saoiJ5b/7
	 a60I5CcMYvCafZZVaqscyxfzrlOIwqKn99Via2g01jofci1jsZ4CMEuyoVDWJT+heSshU
	 4J1WvMm1YV+yVPFhGtN3klyeijPq+mffJzK96GHX5Ng2/JQojHGk5LziIzsp81jSFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKZa00HJ;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD71606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKZa00HJ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so210223b3a.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955133; x=1797559933; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IOAlm8KQklwXwx+FUI+61A6XNHgxmLoWkMa2xiahnok=;
        b=FKZa00HJgmD4PI4ZGS3gpSPb/JEODjGnZZQlmHYO3QiLRbSelV2CEeIfBtTRiw2yGr
         9b7Bmkxo0nvki8Cmp03DMzpQNg9qCgUiyveNQ/4c4oiUc/ihyZ/fqzF1cf/Iu68/Pk5C
         6SKaKJoPtRLcHUj67vn03J+ke/D0OJvub72a+n/ZhDKZxNptBpBM3JKRCKr0Ck5wTp2J
         HoaQC7qszDXSX/9GUDsus4Yfa9aUDYuToNjx2s1YqcSma9xNLiybrDx8GHmdd9QWcPQr
         MWXfTlCDyoiaWnaVEDzgzWqQmrqknatZlu+j0hdBO6/sJ/kvJyUp67BYRnZ95OtiC8Ks
         XVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955133; x=1797559933;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IOAlm8KQklwXwx+FUI+61A6XNHgxmLoWkMa2xiahnok=;
        b=j7C3ri8olVgUBy2IW+ek869v1goNVRYsg+WbTnCz2fBF0EcpA5v0bd1mm6cScHw4MF
         IzqYQ6SOEtU3H6g7IHwtBzkYUNAwP5XlQ0KIyJYYKp0NyOOr7SswxisxKPRQcZnPpXuH
         v3M4I2TlIncCh+Hk+UDWi0QlU1jYuwrISguRkx+/IfcBCkjERfvKYv+tGmiFFFPm+0kx
         d69HDD/l51fCygCCrvyL04j5BTyfjZAX5qV0GmpnGeQG3ymTqlkPZsoiHjcrQKXuzuyx
         uHRZ5noyPDOj0b6/Q7eU7tEkx83OoJrtrsTRrpp0Jmzpl+1/dwdc3TBF65yR7O+q4rcV
         iMKg==
X-Gm-Message-State: AB4q+uHCvyvGqclBNcckCffxUX4IVxovwx0WBoWwq0Py7gQ19IAz4c0S
	HOr977ZV14yjUGlsUkxrkkXdpXLQ26XOMneva/4iuWI/DKQ8E7kuE8OUOadyAvy6Pmg=
X-Gm-Gg: AZFdTZebGbai8ZwKtiNfHafspQkI2LZcughzZ10wOIQ8/lTrvdRQDZlJh5uGFXL7HiD
	JPXVy5IBzO5BSnyHhQCrXSXI+PjvyUTNKK0POB0qYeSfFesjT1GdV3BT3BRGrr26n6KyIZd/1mu
	hrJfKqxjhqHRKtJPxqjqTeSA501U4l8WuTEu+tX9ldjrfpZzfINSAwYqH1X9C2CtwmEoavdtAEN
	B4nL3CZ5Pkr/qheoHLH/wCgW8RUckQVdoZ2Qh+bVi/4I4gKBdSVqZMCTItxi0DpZK7vBz8AtIf4
	005BJoLcitI7P2uQAEXTza0CErjtf/UNAinMi1KgJZv2GYynlkVqdOdRQwibxLUfKbXuqZfp5T/
	Zc3tiDKv/olAjJNOGteMEYJ1ry+r0gDq4HguVWGtn2+58iSmFneyff6a3ffCmfAX8Og3ddaw7Ks
	OZoBgxylycNu3oc+yE+s+BglaZ685c8UE8fEHvJ1FbkoaCv9GdAvdnGYaeUNatMPUKjzPt//KF/
	p4sSuxmMkO3yecTxFVBUhyut3R90Z9qPMxWAOUHqYvaVrIGBDlM5va04OUDyl4r
X-Received: by 2002:a05:6a00:330b:b0:8e3:8df6:2d89 with SMTP id d2e1a72fcca58-8e7c469c268mr1354308b3a.7.1796955133357;
        Thu, 10 Dec 2026 18:12:13 -0800 (PST)
Received: from [172.17.0.2] ([20.120.247.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f41bsm483710b3a.44.2026.12.10.18.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:12:12 -0800 (PST)
Message-ID: <6b1b5bfc.c2509344.19377d.c075@mx.google.com>
Date: Thu, 10 Dec 2026 18:12:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3094422932010732550=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: client/btpclient: Security Level reporting
In-Reply-To: <20261210093036.2403214-2-frederic.danis@collabora.com>
References: <20261210093036.2403214-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3094422932010732550==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238070/

---Test result---

Test Summary:
CheckPatch                    PASS      1.27 seconds
GitLint                       PASS      0.91 seconds
BuildEll                      PASS      17.00 seconds
BluezMake                     PASS      234.83 seconds
MakeCheck                     PASS      13.94 seconds
MakeDistcheck                 PASS      120.82 seconds
CheckValgrind                 PASS      296.28 seconds
CheckSmatch                   PASS      243.27 seconds
bluezmakeextell               PASS      79.35 seconds
TestFunctional                PASS      1053.77 seconds
IncrementalBuild              PASS      253.42 seconds
ScanBuild                     PASS      878.10 seconds



https://github.com/bluez/bluez/pull/3019

---
Regards,
Linux Bluetooth


--===============3094422932010732550==--
