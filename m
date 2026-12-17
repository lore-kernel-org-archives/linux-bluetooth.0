Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535653;
	b=LhB8KtmMW9wl/VEAJ7CPswqOf0xEhsEu4XbOk5nBA85ScGIS9zZW5JSgM/MSKX3fzAlG
	 9GY4Akn8XzrotQLiepiXo2nhjGZSp5rQ0Fq9tS9dNxvF1jaZ1JtnPvd4ntmCEOIcNMyeZ
	 DgkFN1zBfVgNKFayrksLFeg4DI/2jfvhuJ3/5AoxLZlm9bmPYXQUFTsiyuG/Q6oPk02Ba
	 kkpkV84hpvKJfgpijQmpNMVq9hXxixz425TS1LN22CH3e2dwX3duihy+rqXsKwyLMFWKT
	 dFX/5WzTCoX0d3z5mAOLebDs/PcSjv41wZJA4PnG257g0pr2AK34x3IMVnSBg2GbB9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=VxHmhjiID50zfjZflYkOGZkIKZsU3e0ZXG5GT1lUtFs=;
	b=sfGd2J0epKUg/rUuZuv79dOP1Iz+b1oFk46wws9X4zlmQVijVWmZ28Wqaw8gb6hY5tcH
	 QfpHb/Yajzge6KNaTOxYyXSVESc8uibbR5dEz3+8wZyLoaqWn/idFpdagAXoRiiseQEXO
	 /iCOi9L6Un7SIaswLk5w9JUjAvyF+LgbG9LTl2fhgv53CGNw5UfW7om/hcYywWwWZD8lP
	 RLJ/gP2Q8YZACx4PKe1ERGRQtSvgAPi5J/DGCqRNF3b2Io2n7W6GsHaOwTHbcFVynlCRi
	 dOTPl1AmvjZHFgPrYen5c/ynlu6sXztykfU4z7CkHq/CyAnO2B0OussnIRRVUYhNEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDJURItS;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFF9606A6A1
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 19:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFF9606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDJURItS
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55fd7f75ff2so13301621cf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535650; x=1798140450; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VxHmhjiID50zfjZflYkOGZkIKZsU3e0ZXG5GT1lUtFs=;
        b=NDJURItSupbws5cttYo8YWL5Ex3b/6lMhXeFyUPk1l/dhFjZtozl3zEC9ZyuKKyrdu
         jSt9AeABvS8qAUwIOTd21g2b5KkKmG4Ubrs5bUVkrMwLMh31kYSvxVzAUrKIvrVMaoxT
         GaDjFw+BU2OGUM9+e7NgDzCkwFc4YsTtlr3c/efL/XAbnLL4wicqfbCPvhvSTGc9QskW
         o16NCfPyqponLNe59x7d+SPsTFI6qvTqvAAxHrPfWwOjxoU6yRH/DE8sQMltVwHX/qDQ
         MlpNiPKBb9FjFVho/4pvGGGYmESL1xZCGbsjWehXe52hei3+GyXJCO7VE/m8hw/gfgbm
         ak7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535650; x=1798140450;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VxHmhjiID50zfjZflYkOGZkIKZsU3e0ZXG5GT1lUtFs=;
        b=Kx3jPVQGSn1NctSEfP3L5bssrwFd6NDV6ER3NlEz6gGeAFV+lVMcMLRox1Pf81E7gV
         pJt62HhrjK2PK2gQu7Y7+YCXd5Z+Civgp3VrYoyTkMqQPRc3QLOyeU9ST2pdbLp3tya0
         ztM0KtyDHJ/q69hKOcRM9xS+Bq0GFryDpDLd++fIIvMZN5ryzsvaOn7JRVl/QEITQ0CA
         MiAnAOkXxm6a9s3Esg7JQp8PByC6oPGMxH8/NO0DQBmtV7ZJ0buOo0XciiyZfEKyPr2I
         oea5skiolb34+iWaUq6Fb474v0onhdF47SUWWIWICbsd0S1O2AWLHBKu/+OR/qgmv/dz
         oXKA==
X-Gm-Message-State: AB4q+uGIeY/2CbiIObJ+d2GrGIpx/qxYXuBNfEmqgLauyl5WxydMt7MZ
	tAeS/tDd9rOdHeLLLZpPLkp2FctItdE6F4bxJHrBKwExFT1lmqNXDp5I8X4OFw==
X-Gm-Gg: AZFdTZddgzsK5iQXA5QqYt/mXuHOI+weDdsz5wyVE+GrU/pjwHwpgLmJviIRI2AwgDr
	xTR2JCmesyXLjWpBO+DEIWgwIc5dxfFkKiuwaV0ccqhbADNgirSRfYTM+JDLThyWyOaDNASsLCK
	wBHFwSCHCR/uz3h4tpg7z+wlWeuUA2KC1ekRLneD1TWoSL6O5swYzM/KXT35lijtNsCfQF7u7pa
	pra4MnLncDjEczeRyrf5WMNYFWwnSjtfVMHCKP1EYFGe7qD0zQgZfTyPJGf6u6DZbKmly5TwG5x
	81OpejDEc6Pc2afvgXkqmhq3Ru3hGKdwdEaZI8iG93+RWrcph/mwQWw1VcmUx/t4qKZs/6rVuaF
	0Qpr4cmdlRIdv+fWKULG5zYQ70mD5Vl1pWw9mVZMEXuoTgLYDNuT+dmdwAn6VDHsKzdzS5emTBz
	dpdE6kmLO3w7N0l3rIuye1IfyXYiPR7km6xHTn/aiZM0f1VOAR4wIEfrarZBjdcmaGWZbiDRY+v
	UqX5/DEQ1nr16T2gi3pmJbFAdKG6rBRuP0MepWY4VdqVkGcUxLFxQu/sF8ubc1xNeL5Yk+3eMkp
	OpVjcbv/Fw==
X-Received: by 2002:a05:622a:1a95:b0:560:2999:ed49 with SMTP id d75a77b69052e-56050acb4b7mr43784851cf.38.1797535649747;
        Thu, 17 Dec 2026 11:27:29 -0800 (PST)
Received: from [172.17.0.2] ([172.214.45.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm50987556d6.32.2026.12.17.11.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:27:29 -0800 (PST)
Message-ID: <6b2437a1.b3368416.b3710.3beb@mx.google.com>
Date: Thu, 17 Dec 2026 11:27:29 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8453953272126460717=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [BlueZ,v1] emulator: Fix use-after-free when a btvirt timeout removes itself
In-Reply-To: <20261217172201.818683-1-luiz.dentz@gmail.com>
References: <20261217172201.818683-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8453953272126460717==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247003/

---Test result---

Test Summary:
CheckPatch                    PASS      0.49 seconds
GitLint                       PASS      0.32 seconds
BuildEll                      PASS      20.31 seconds
BluezMake                     PASS      322.93 seconds
MakeCheck                     PASS      14.69 seconds
MakeDistcheck                 PASS      148.99 seconds
CheckValgrind                 PASS      363.96 seconds
CheckSmatch                   PASS      325.11 seconds
bluezmakeextell               PASS      101.98 seconds
TestFunctional                PASS      1637.43 seconds
IncrementalBuild              PASS      329.13 seconds
ScanBuild                     PASS      1237.32 seconds



https://github.com/bluez/bluez/pull/3065

---
Regards,
Linux Bluetooth


--===============8453953272126460717==--
