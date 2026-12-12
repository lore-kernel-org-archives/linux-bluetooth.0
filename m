Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104395;
	b=sy/TIU01ab/e5E/xJMzFS8Avw5BZOCR7cc1nbwim01xsADLoalnNXLaXmjm1YMxFow9I
	 AMWWQcnN/3neVQ1JYpDcXYPBGnLXZP/zqOle/Kx5aRJquneFOByieM8jxkGl7CW0bWGwh
	 bVxt3srQ5nDPsnVq7kd2GKmrAV51Tv/QIRfrsBQps+sF1PYI092ey+YkY3xXlgXe5heva
	 7qWJ/CcWwvogSn2az48f0XoO+wrySaVVFucaN1yXs3M1jdtM9GR2ZHGyZTqPKboKFcAn8
	 PITIF+naoGugiFD6cju0l6CcWvDmF5cvYVkAJ5cGYehGETd7z7e4Rodg8AHZDIYC7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=JkYRTLLdwAf4t0P7nGYHg12nDz6aL4Pb9TMY3Oa+buQ=;
	b=kzyvfGjRbVOkPsotJ/fHdPJJgOq4VcvXVGl069jAq4UaNj5IolUeMsTQCXUXfDL037cj
	 nYRIVtVdk+PDOZaHxndODnloHlAktCJvn3RfXapOtdEaEJDjHgWiCpcn3o3kOdbVTYw9N
	 AS5LRFov7lAMxo/xlvB5FgQRWT8OVQ328sqFmhmLnFILdigeKAxLYnrjZiuorXs0pIeeo
	 vhymxoua9ext7rN4vdABwxd20fZUI3Ddfba1GYnZyoHB27OeNUciLppDYOfoMyshweHi6
	 9EzGyV/nsrArzca+0iziB3K6f0VNGiwGwAU7WxRUZdUwbb8Wf5qmGcZQdRuaewkUH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vphM/yo0";
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED6F606A31D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 19:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vphM/yo0
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4c5d8c7f326so860927b6e.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104394; x=1797709194; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JkYRTLLdwAf4t0P7nGYHg12nDz6aL4Pb9TMY3Oa+buQ=;
        b=vphM/yo0Gz9OZermdVYkaDn7b6aIhe6saIdbY36FgqADicz1RbkmMSgHQrRCIBgxnc
         w/EeI2Ctn3D1otBIra8uovgzAP7P7g2tCfsTfCAfaK/OnerJSP/flkQVFlo2e4xI4YDu
         yg04pLYXHwBfH/zm6SZkU0QngTq9GWR15MSecgdrfKbj7WWd29yzxkGGXhH9rET883wp
         yl30ZikRlPLzZr+wj+z+x2dR1PSrvSrls5Ng3X0TPOrLXaWVtsz3ThcGpkRug0pAbpot
         zS/9i0GfBR4p5+9m9eADMfn/BsPBlyS+DxGBMRnRJnXURfgHJ40VKgdCHrlhnhULdHA5
         Nq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104394; x=1797709194;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkYRTLLdwAf4t0P7nGYHg12nDz6aL4Pb9TMY3Oa+buQ=;
        b=PBRwkl7NUVyzRXRk2lXcHrZ+br0ysvoBLPRVMeYUFcw+gFe+KSisSjH17bxVSmrhpQ
         eoll0I1ucuTri5wz5KXe5ZVMKD/pU9KFpxlFyUD/F6z4EO0i8YS43pVP1Z62V8MQ0phb
         1IdwB366pmtGjZ7Mx1mZIKE6QgevrDPtdePkMvg2Ydl/suhvXAS6qRElXy6q9+ZGuJ2u
         5pCzq22LvccVTEVf8y8PDWyKsk1609I549pHvguj/HrkTogKXbJGrfgY+cCNGIiGZN9J
         BqUPLu+M/MbickB3S/DvNBowmtCC9HliI+qR0Sap+BJJ29NkUUkPY32qfYpgtmMjPGlD
         ANUQ==
X-Gm-Message-State: APuU4Z9+X0OjVOq1MtUh+LaC8ORw31czw3br7fYD2oeamaoLWDSc2CxS
	B8wkJsxo6d4Yq02QGvsWv11rZKaIaS++8qO4Cr9eV8RSSfi0Qin/+mE14Fj7Ww==
X-Gm-Gg: AZFdTZdrviGWy53zvzlYrsTjhGSD/r0//jdwqGAs1fPZ8CU8eMcF5tLVu+Uyt7wxWIa
	myEkdtty5bgdw0vpCpvmliuKFJSC90frXscItajiSLJoZvOJu8fLmeoGg/TJSclt5EY7/uLM2EQ
	8ry9YHldBY30dGuuOLmRYKCLGWgr+zUvFCFe8KYET7En0cWgSrXKb/Ap8Qlrs4SZ+IMj3wuXojQ
	eo+dHHaQOWR5vnXyk65HbgjM98hlGuXTJFsMVLIRuapkwDZAnnxSJmLXAvalMM+XJLvjjQYCdsU
	cXiT61o6cztky9ocKfMsBLMfHiqvCdYT9JVTeT8lVbJsqiElE2GKsEfFyS5QdAT1wiamLoKRk53
	psFKxswGpzbomk88+xo3y7tQ3uiRXuot9LlBMm+TWk+v+3hmKRXt3QyRunJ9/bPIAcRflz73SlB
	/FzDzo7UVswTMpW8ee/hd+KJ2yVyTuTIiYqDAcIRpTWrdQGOqBZeuFWkw1JErwPA74VPcZ1WIFc
	xGSCaNHqod3tsxoTrBg95CfY03RsESq9s2Q4y5n85pZNEv69/yyHsOlOHWVZ9c=
X-Received: by 2002:a05:6808:1495:b0:57e:6453:87cc with SMTP id 5614622812f47-57fedd13aaemr2213672b6e.66.1797104394409;
        Sat, 12 Dec 2026 11:39:54 -0800 (PST)
Received: from [172.17.0.2] ([20.59.237.131])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm2146839b6e.9.2026.12.12.11.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:39:53 -0800 (PST)
Message-ID: <6b1da309.08f94d98.1a10d3.cfe7@mx.google.com>
Date: Sat, 12 Dec 2026 11:39:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3898940008240208082=="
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
To: linux-bluetooth@vger.kernel.org, pointerliu@126.com
Subject: RE: [1/2] Bluetooth: MGMT: Fix use-after-free in mgmt_get_adv_discov_flags()
In-Reply-To: <20261212115615.1442059-1-pointerliu@126.com>
References: <20261212115615.1442059-1-pointerliu@126.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3898940008240208082==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241058/

---Test result---

Test Summary:
CheckPatch                    PASS      1.43 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.58 seconds
SubjectPrefix                 PASS      0.20 seconds
BuildKernel                   PASS      30.91 seconds
CheckAllWarning               PASS      34.81 seconds
CheckSparse                   PASS      37.57 seconds
BuildKernel32                 PASS      30.40 seconds
CheckKernelLLVM               PASS      34.03 seconds
TestRunnerSetup               PASS      752.27 seconds
TestRunner_mgmt-tester        PASS      89.08 seconds
TestRunner_mesh-tester        PASS      4.49 seconds
IncrementalBuild              PASS      32.63 seconds



https://github.com/bluez/bluetooth-next/pull/1359

---
Regards,
Linux Bluetooth


--===============3898940008240208082==--
