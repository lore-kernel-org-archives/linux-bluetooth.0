Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749484;
	b=WVfB33KUeLlVWYsyCYqUf9npPDwWHdzpnj4vZSWPPfcZCsYszFpStEdAYaFWV+oNTKGR
	 QuKgeEViECqTtVp58vDjhvEDGSJ0cDA9qGamsFojRmNyhXwHujIwJD5bc45D7Gtnu99Cx
	 zTf2+HfE7c4AUcwR1/EiXsNPMhZBQfRiykPJWY1gjnSeoz6iMVQKE5HXsyDtIFO3bJnmC
	 wjf9zzb8qiugE4UbMegdyFP7DFOuT4MxnVB87z7Ta8lpYayAycBL9KXDmrZUd+JPsdQ3s
	 G1tCAgRUCYGscKS1R5v6zdZJo564K0zrOd579dze9kG4V1vB9YGrvmgGY3htKC87o9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=rRTnGXk7wWUpqIpoFsc9OaFvqB2yuANxoRMWLfpfR64=;
	b=5Mxf8NvITdZpKhCFXnept5HXh7HlxNDLGx4qfOV7X+pxaruT9FWcsGmg59gVFphxCX7K
	 pCgopQ2b4oWU309xfmGaG7mtxoZzvV2T0VrgY0dh4msLny0q/VVd1ZN0djk88eTV+Gsgd
	 PU9v2jHMrC04IEtImCKAbxvzsOUgb75GEKGGTrG0TnCmHuoiiLwlqcaM2R4kHe3XIlL7p
	 AWOoiIAYIn5JBjmgCPh+2MdHccPsDQaIz3QZw6m+PRVdBvTZHN1Uc5nIQ6uly1EYyyoyt
	 FjgGX+JSkrqM6PH3B2m2Er2UBsSt9Z2dXCEzgmWJzzJHYrKGDRrqWgG2j/XRQWLOnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmUX1ICE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C5E606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmUX1ICE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so28272b3a.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749483; x=1797354283; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRTnGXk7wWUpqIpoFsc9OaFvqB2yuANxoRMWLfpfR64=;
        b=DmUX1ICEnS/SnioezL0E+U4OW2aVPVUZBN69bjCdLBV1z8rFwLj2+liejofIyNO732
         pwuCcUkvhp/lom/jvAyiBM3lqNcN9rF+g7/Dnnuaol5GaRlNhtbeblFJ9oAyyJm+XZy5
         aBES0X0/vyu0Fp6xshYCV0txBt8lUr7p5THcXTsdsPpDFXeit9gNZuDPBh5p+RtzFpPc
         G6BDZJJksZI/txZFppc13uk46WtWPF7nkMkmjtgUNmTQd5yys22E5NK6OvsgKB2uRNf4
         HFjcVX6o5OvS4Rky9YE9tbtPHACnXHVzTKNJIAmbiap1N2DDnKkAJP6GBKTgIXY3n+Uq
         sGtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749483; x=1797354283;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRTnGXk7wWUpqIpoFsc9OaFvqB2yuANxoRMWLfpfR64=;
        b=nJAYgZie9lOcaG3klRKNMHbg6oyWB5pHZ/ad+PoPeBxk1td22UMxV6fGaXrnHpjwTo
         A57/2rxyT2XPoGP5+BZB7GiG396zfUc1udaEEkY3Ce/GBw2+hVkbFkzJiAZNLK+IeKQw
         xfVx77bWdPHAIvolN5ezwE2W/oBkbioadArnhOTn6NbdZBQqI9guCvMQPhPsm8QYrPk0
         iTftfYF4OG7JwVNgOJdcAz0KMS0X3xxz6jyffD7c2xSNZB8QU9AjgPVBxeaf3wtoiEE5
         SiQxeFAGAJUUkOHw5yJGucRnxXLX/XzGACXpPPN0X3isRJM45ZyzG2oKtxyZxZH6mBGP
         dsnA==
X-Gm-Message-State: AB4q+uEDcPUjdAMF8L2gmz1+ves9L6od+aS87LWx7rLOAzoRuPKreTbP
	s/3Waioee07XTF7CoPILTbDkgEoqptSuIhJGHMeNi3Xvc2cLB3oOl9YY5Ax/lg==
X-Gm-Gg: AZFdTZdazOCn/1LlHKw/MJ3XHbewI1CaBxWQWAwtN9y5raMvKnrbhZ+WkuWu9PzdjF+
	aUFrNhGlKNpVz491ye5cLzNh9fM9JWa+74VV6yXqIwKGp+obhpGdZ2V3aPYi/sXRZYTVIF+1dO3
	BG8ZCfZw09quL2jVbZuF+sC/s81IBR/IRWOom9ErKApzCJnHEIVemq0fN6JakEUe1eAeqO1oPIi
	RU8S7HzX3tw/eon/aVlUYNOqX3zYA07eQqbCdrjS1NpOsv5FwZQBx6BjmRASYR6u7lhL8ismLDM
	ZoLhLyc55UaqcxRPKD0ZwiwJBEHBmgd7rX5tfeg4qzxy+z3r7ihJq17cvg9IdiLC1OuU2vaSuQt
	voZDK0yXUf135v5HJjVV+pgyJygmwE3FmJ8TPHDgw1S642TiLoBeNaNdA8ND4IgVjoQYe+1Q9XC
	Wb2a/B2WLHUvm3AnRpw1QJkZjjwhOGrbUxJd22T/pZ9OvNphAPWpYZK0cAwpYpg62xVRwJ9TrA0
	HoR42X7B/jEcl5RYGmQPoBQPlNj6mpvma2mCqLPeMaqR5qJvF3r0LWaPgWrBBrmpbFLzKMtcEcg
	BOPxPvQBEQ==
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr255918a91.3.1796749483168;
        Tue, 08 Dec 2026 09:04:43 -0800 (PST)
Received: from [172.17.0.2] ([20.120.252.197])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f824ba8sm2060923a91.4.2026.12.08.09.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:04:42 -0800 (PST)
Message-ID: <6b1838aa.a7813b0d.3511a7.c6b1@mx.google.com>
Date: Tue, 08 Dec 2026 09:04:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3997253085891452129=="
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
To: linux-bluetooth@vger.kernel.org, enderaoelyther@gmail.com
Subject: RE: Bluetooth: Fix BR/EDR link key PIN length handling
In-Reply-To: <20261208151606.62341-2-enderaoelyther@gmail.com>
References: <20261208151606.62341-2-enderaoelyther@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3997253085891452129==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235838/

---Test result---

Test Summary:
CheckPatch                    PASS      1.51 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.37 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      23.80 seconds
CheckAllWarning               PASS      27.61 seconds
CheckSparse                   WARNING   29.56 seconds
BuildKernel32                 PASS      24.70 seconds
CheckKernelLLVM               PASS      25.77 seconds
TestRunnerSetup               PASS      560.35 seconds
TestRunner_l2cap-tester       FAIL      16.70 seconds
TestRunner_iso-tester         PASS      13.50 seconds
TestRunner_bnep-tester        PASS      2.89 seconds
TestRunner_mgmt-tester        PASS      84.91 seconds
TestRunner_rfcomm-tester      PASS      4.11 seconds
TestRunner_sco-tester         PASS      5.11 seconds
TestRunner_ioctl-tester       PASS      4.34 seconds
TestRunner_mesh-tester        PASS      4.28 seconds
TestRunner_smp-tester         PASS      3.98 seconds
TestRunner_userchan-tester    PASS      2.89 seconds
TestRunner_6lowpan-tester     PASS      4.04 seconds
IncrementalBuild              PASS      24.97 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_l2cap-tester - FAIL
Desc: Run l2cap-tester with test-runner
Output:
Total: 152, Passed: 149 (98.0%), Failed: 3, Not Run: 0

Failed Test Cases
L2CAP BR/EDR Client PIN Code Change Sec - Success    Failed       0.018 seconds
L2CAP BR/EDR Client - Read 32k Success               Timed out    2.007 seconds
L2CAP BR/EDR Client - RX Timestamping                Failed       0.016 seconds
L2CAP BR/EDR Server - Security Block Pairing Failed  Passed       0.015 seconds


https://github.com/bluez/bluetooth-next/pull/1319

---
Regards,
Linux Bluetooth


--===============3997253085891452129==--
