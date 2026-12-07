Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639144;
	b=f8YJn9cBraCzMjeF4ijsiPjC6PNeN/ZE6avsfDwelLdz6cKJ+2aFMU6JomGelsyGZsQ+
	 QgXSH/adRG4UpWe6w+YINQdFAGgEp6tTjm3f+nBeDUZ4ZStsWxmqtfSvjOKvSs2mzQfx8
	 qDBm67G6n7OLJEsAWHrFamb1noFy2Ptg42bUk8kIaFk4tId3VDiuY95K0ZTOThlm1hwBt
	 u5bX0qODaiNHVbh7RWHy6KeCQxKCETVTzlA+/hf9lMvc47FfKX0nD5cQ9q0JU6vp4oWmZ
	 mF+5h2wmKqy5ztqOCnHgAnGKSt+OIo1mDUAFISQUQ81h2G0+crwzhKNR6Vso8iL3/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=gsgUJe+rQiVyNNyoHld0P7mJvX9BohJ38ZGZsP7Mb5g=;
	b=AikXPxnPiOPFhvW1vQpU7gjEeRHQWfu4tNIrfMnbOKFo4dwenokHpq+8pzaZC+8sS1dI
	 bGSIFn33e+w92etf6bRwmyfvrekxhDuhif9YaBBupCBo52F5STzIjdWIy+1cZBAdhGLJ0
	 zygqrn7K9ZWYBaP0rSj4HZg5obpnfAMNyIwzA9Es01oA7pYWupjuOfQtG2oD850XNoRql
	 6PfDkEsssOYNG07m2/gdPxh5VPNzEcv+rJ2KVKL+eDYwGc/dnY2C2BoRwKR4p5WR0+qtO
	 /4SOWVLOVDMhgbmzZO+8MJxZxArZaXWEWlLJO0EWvtMm1FLzrZAaf21b9qZ7oXZicmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFNV8ptw;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195CB606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 10:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFNV8ptw
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-847ac7ccd85so1635754a34.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 02:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639143; x=1797243943; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gsgUJe+rQiVyNNyoHld0P7mJvX9BohJ38ZGZsP7Mb5g=;
        b=XFNV8ptwkpakFh8aH7zcaZn+vTUMlAByo3C1JRyLazeRZVnG1AYfHpqBmy5vuB118F
         n/vfmj1L8DA9HMOPB5Syt79Jo1o3oq9bz/blL8pLA+Y7ynC1yJ+x9m8UNa+u5tfD5Ya+
         yNbpwZSUOBQKSM9lV8uJXBWbET8jbCNaMsR3BVS0L92K4MZTDk5TuME7U1ibLm4QViv/
         tx3alo65AkTzqDY0wVSu68ifXem/zcuOaAd18tcLwdAd5z/Yy8hFxvceHQbDlVZQ19qh
         k2NVDQjHBzIQ4TiVrfemsVCd4MilJZR8X17sjiC5mRfss4sfPJdXamBlEUIoLa8bnHVO
         pLug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639143; x=1797243943;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gsgUJe+rQiVyNNyoHld0P7mJvX9BohJ38ZGZsP7Mb5g=;
        b=zg26I7f9a6vnnOiGIIXnHtf7MunlEcrGZIm4RpMDy6Sd8A44xlarLI7AlHAopOohID
         18QI9E+Pii4Yzk/oF7jS/maLsdp2Q2P9A2m1DfnUD2MgUsIlt5p+Wu20v9ownrkPY69w
         k2hH5O6dJRvSAVNeDw/K+GoO/eYbG5XfHPcKomdPAenwzuT6d341w24lJLLu3QCgpmIm
         mhx7n44MxYyU6Pah3aXSmRJv4ddite4bDNzxI9fxhAZ06jZ2//yVU1ubUCnIqtIq66+M
         YCTl7i/RPsi+eg9vtYebt/U6ENsLnpsVDN/N0/rG7IfqHp8b7NJXsbY6wGluoS8QHYjp
         0dPg==
X-Gm-Message-State: APuU4Z8zQdydEyLlq9uW+vMeAYWr4zPLbZ0Cb69l2w+4fO1vbm8aOnh6
	wSjBBj71WqzkSPFXJHKdyWQmUt2kRgw7aRCZaydf0onMgQNRLClDEyw1SRbreA==
X-Gm-Gg: AZFdTZd2mZPNcDFNygiNR+a3/eK4Klp38zEDTa7kbZ5udkfbq4c9n2AnLEbq/0qcmPK
	jmTYk54rtywlrXyxPRgBEW36Yx55HepuX2rQmwMeY8CgEdZcfpBHv41rpXIcuJuJakgUupc7bNJ
	6l6tk1Q1ZEWtm1xt5QvyWbUTCn7Yl0xW7pbS8XSRPqo98Ek6AQJ3YuEq5m6XcruBRTKAmqDrliG
	f/MZr/0ZYe4NzpmcJA3CoMY+whnZGHCCw5W/59rMeIE50E7ccJ3RfQ+KyaAFfkcVvY7zw8xvVy6
	yFwBK5eYy1bHqrkTKfOEf3NmjG0mmDaL7Cw+iFOuLLWh73KgDNtlJwQgQWEa60a7/jk0b5PP6sZ
	iuugyIfOGeSfpllzd0in55QCx+pr+sJQpG9sNSNBgdPpzgle/4Z4iwR11IOHjfAIywXuMfzcJL9
	mOXg56RuGG/mxKK2OUZ5R/JxVlUpgHGl3AQq9JPKZhJqDYYZlCptkeR+B2SvWzEvtzv+ThL6ChR
	9J6dEDTLMPhblRdwt/Fv70lpOOBWN08jsCXRl7bF+CjEy05KrwAXZrFQEwyfA==
X-Received: by 2002:a05:6830:4c18:b0:862:c4ae:7fca with SMTP id 46e09a7af769-863f8a0db53mr10564199a34.26.1796639143016;
        Mon, 07 Dec 2026 02:25:43 -0800 (PST)
Received: from [172.17.0.2] ([20.64.107.28])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm10167053a34.25.2026.12.07.02.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:25:42 -0800 (PST)
Message-ID: <6b1689a6.d643d4e7.2f28e.9170@mx.google.com>
Date: Mon, 07 Dec 2026 02:25:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6763460493618567579=="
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
To: linux-bluetooth@vger.kernel.org, sadiq@sadiqpk.org
Subject: RE: obexd: Add "IM" filter type
In-Reply-To: <20261207073541.602504-2-sadiq@sadiqpk.org>
References: <20261207073541.602504-2-sadiq@sadiqpk.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6763460493618567579==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233996/

---Test result---

Test Summary:
CheckPatch                    PASS      0.65 seconds
GitLint                       PASS      0.48 seconds
BuildEll                      PASS      13.93 seconds
BluezMake                     PASS      185.80 seconds
CheckSmatch                   PASS      191.37 seconds
bluezmakeextell               PASS      64.12 seconds
TestFunctional                PASS      909.44 seconds
IncrementalBuild              PASS      197.65 seconds
ScanBuild                     PASS      680.57 seconds



https://github.com/bluez/bluez/pull/2988

---
Regards,
Linux Bluetooth


--===============6763460493618567579==--
