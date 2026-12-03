Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319808;
	b=eNT3cRIPp4DNP8EVkjT0CrYu+xzRKoYNSzVgTIR8o4lBf9TfNMKPgITlUwDuQeyAGoWF
	 x5NimybgIUcUIa8nU1QeIwVOlGO0bgjNcaSd5o/vTlRu657d8zJKT4Qz3Qcs/IVeh4QNL
	 65NlGEFhiVyuv9NHJ/oi/xLDR2oapDCIgofE8FtTjL9EBuaJB6/z0SEyqNI00esL/T7pr
	 dT79LT/hyQLptOX/JSOnlLNgkH39lCafY2FdhWJpq7fBKWo2Xsi5hjI0pVu3E1yk+CO2H
	 jgYNKzgK4G4KFRn0jDJpcHuQiFmtuFSDyZxf4uZN6AD9vx1DP2pfop3OjX1l1CNEZqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=rJg73TPnkHRlBcCi/g1M+6luW6VlVOX3O9yQ0dS2ECg=;
	b=tX1TBh2rbpzNBqlgLlaaF3dAMTegSAVWI38zSh8WrLlC4sN9dDjYl0VSrNhX1NKaEhF7
	 hVUy09oOkJ2iKh3iLH9zvXJO97zI8PeAWh9EzSG+1hDECGsaC82m6gXJUFnfht8RHultX
	 bqMLaSKGL/8mep8OU7w6tJIlzPDo8Mr0Tw2TKmAnN6tCvXWPQsO+Cm2YkLo0bpPluKwSW
	 m1eUzb8jkjKscsIYkXs3a02B9w12PIES5UzPOOadU25qeKbHbDmJtKY5/zUPxzGEgsqNQ
	 dRVbfeCviybPCFqLyO2X7dj5azHssGbZQWIGe7NwNuoY8gwHxOTwwDVRRER4EZJ+hAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADKjV1Mr;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368E3606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 17:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADKjV1Mr
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862bb0a189aso53411a34.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 09:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319807; x=1796924607; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rJg73TPnkHRlBcCi/g1M+6luW6VlVOX3O9yQ0dS2ECg=;
        b=ADKjV1Mr95P2qvJBSBLwf51iBbPnhvJJTQdgCubLTXiT2XEyGMrAxZjEdrYGchGaen
         0OZLv+8ktyWTheqNpyQ7MU0TvtbdGRwqKpAUSOIIJa2F79CQvOSbrwcADROHX81DwPa4
         b5ygc/kIWiB7q9u82Jrg4+7aCYCngu0Zgd4wTF4gwE9ShFAJfX6Xca2B8yg7CtQGnq67
         mze2rlbA8AZgmIAv/X2x/3URzmaJ2wCxssk0ZJJ5xqXXFJNTmHuNKtZktspkfJVrTH/h
         Oy1ExKM+gQwTrsLqoykobEtIc2biZDE+vpiIKL5ivsjFrqM3sauNMVQltFBzkB4QhWDO
         szSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319807; x=1796924607;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rJg73TPnkHRlBcCi/g1M+6luW6VlVOX3O9yQ0dS2ECg=;
        b=x6RcK1kRqzmxqdBXg9a+rS2wq2Fj+RZ+ZD6JX9qjQIfhyCIji2O91IpEnYn2+DRoXs
         Ed2XIoqQU8iffawsU5Le9uf+FzvQdWvIs4ghK+LVLuPsHIXcjm/vRLcY0JGvDFdvkKE+
         /wCEw6L3hs9lCdrPfgCf3AttXK76cSz44/8Cqmq1hbx/c9kuc6hoHmvkgayxNYMEOThy
         RUmQsiXgch/mlwRnktos+4E94RP4RDV63oJZyiShGHDRv/uMcBn7Njyod3qJviHcQ9TB
         x6U2bY8QlfXEs7seiGKXu1H5BGm3DGxnxyedNqSHlaKwUa6cYlQcwtpjm28U7MX2qlU6
         VQ3g==
X-Gm-Message-State: APuU4Z+lzsessH1aUuqxqRTS41KSCUexhAJPmE8BTTXLYyCd2YWAtKDv
	HafCBOVLGgUtR85hdASPDhk7Icwn0CFxRDXLwqL+aLACAond2eAJmTq2YcYRTg==
X-Gm-Gg: AZFdTZddKYv5LA175bMG/aypVJ7vTQDm+YR7ZUDdrR+JuZwdKBwkaH/jAnE3jSPzKG2
	5KiDXJw5frossmhZVx3FdtdCfeVhKqa5hCiZvGD9Rrb12pek77dvwrWasgP5bkR3epPNE6ZRY4G
	gh/S9mHOoHJN2FD2YtYoW+FisMlkuvnzdNNFfJm5cnHrOu5NQ7w5GR21UZFAOWZO4iigp7BSiIq
	RFHyMsToQzmd9S/WTpFWE9OJon8QjymkpDxVtk5PRzTTcAr20IQjhANXWIlI6PhHFgMQ0T83ZQq
	gnnT4iAv2Gu7ZeLBn+aL3/kJH/t/p3HEBjWuWPgqVvzCVsueGRrOoTKtB32FSgIntufk22FgwoA
	fIh9Qr1WhrYRtnd/y6hYIyNTP2SwB8H+SD3WrYcEts/JBdGXQYydpXM0+k8cUSqzpp5N0C0+4Bn
	l3IjttxuAPxgtK1Cc8CyruCaxZTEnz39/77pPmTt0gCgEP+JKB7dq/CYyIWcol77dUGwyAZrVRy
	jJg+HLQM2iZ4nsvsCgImUP01yNwQ5qzXBJw/t5uP99s3p5XNKfCuJ+ibaEE5Jxa
X-Received: by 2002:a05:6830:34aa:b0:862:b979:866e with SMTP id 46e09a7af769-86315674ddfmr54352462a34.12.1796319807022;
        Thu, 03 Dec 2026 09:43:27 -0800 (PST)
Received: from [172.17.0.2] ([172.171.15.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690f53dsm32794609a34.19.2026.12.03.09.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:43:26 -0800 (PST)
Message-ID: <6b11aa3e.ed0b4dca.1747f.6919@mx.google.com>
Date: Thu, 03 Dec 2026 09:43:26 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4981436336304583648=="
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
To: linux-bluetooth@vger.kernel.org, nauta@google.com
Subject: RE: [BlueZ,v2] midi: Fix stall when timestampHigh is zero
In-Reply-To: <20261203164225.3278460-1-nauta@google.com>
References: <20261203164225.3278460-1-nauta@google.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4981436336304583648==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230861/

---Test result---

Test Summary:
CheckPatch                    PASS      0.34 seconds
GitLint                       PASS      0.25 seconds
BuildEll                      PASS      14.10 seconds
BluezMake                     PASS      185.15 seconds
MakeCheck                     PASS      0.62 seconds
MakeDistcheck                 PASS      104.07 seconds
CheckValgrind                 PASS      98.66 seconds
CheckSmatch                   PASS      195.92 seconds
bluezmakeextell               PASS      67.61 seconds
TestFunctional                PASS      912.17 seconds
IncrementalBuild              PASS      181.81 seconds
ScanBuild                     PASS      672.56 seconds



https://github.com/bluez/bluez/pull/2973

---
Regards,
Linux Bluetooth


--===============4981436336304583648==--
