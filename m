Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435213;
	b=ik4qGLOqI+ajQ/vOHq/7TaaFesdV1+PHQblgaI9xdBH9yW8cx6rF6bTfxZRyZD+p71b3
	 t+ILZSbBpAiHHRYDrKZ3E32ShZgVanWOe51KmJuLLeqDRVIzbXvqXXoXq684oU7Qiogk8
	 e1+Lnt78ZB+RZbMIPsujAWOt9v33idrhIOomsxvdO9ntD0jzJvs61r3qy5I/MOGsGfpdn
	 ddbtaGuRfonKdJse8UV3fonUuK1iL3fU3VTWOqgsrxmb+Y06wkqaJe/orqT6dTOupz6+u
	 mBcSAoc6uN56J5XPrIWMzYQo6jTv+XejkT4PDEmQjWne1/IIFh2yLBZm1aYKJvnPUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=C4dTMG4ufL5ju2CmqBhGuaPcR9m/rmS17LFRLLephuI=;
	b=cN/0BK8ocKCWeZowm32RFP33kfX97NpdJO9mEulVdxtLflQNvtdpahqaHykroXIWuHDx
	 QVeIzEdlI5ogAb52kOwIQ+nfkl1sP0IUhDCnCft9Cz3+bahFKUYdyvSIqQ1XazxNmMtEi
	 hl4OAyQtpA0wB+kRJqnVt7GNaWIZP111gWEzqrznF4+Dy7S/ACVbzcW7Upk7u9mqSthVs
	 TDFy4oBvwHsxExd3FhfeflBZaOHRSmdSpVxTnHpXs434ljEAHlqJ7EZ/zoNbB11ppQpeV
	 BhxQ+ApGSxzoKk16j/IojrOtujxpfLCOcPQCUq28LpZjZ3y/jOTaUmlSjyeWG0ykQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsGj411u;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F475606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F475606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsGj411u
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8650c6922d4so917330a34.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435212; x=1798040012; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C4dTMG4ufL5ju2CmqBhGuaPcR9m/rmS17LFRLLephuI=;
        b=EsGj411u68URQ/mhht1PNIB7A68UIjChS+Y/n4X1jeiZP5bc3rFfHjh6CornBRy8D0
         AYY+qFJ478mikC2PeMYQMksFQIE2IgV7BYufbX9MnloLGSFPFq7YkC+efJj9BVyBhQ1D
         UkAB2p9vxPS+k7BCbKi3BfJTKyiOobb4e+RJ2Qb2rLcKS0velMyAq82RvvaMX+oxueSg
         WsDDOkMgCFkkRqEvgYUTqrrrl4iH8dhsBLIn2qxz20/ZGqZFtgLWLFU+iYs5181lzbDv
         Rn1uKUbWG8Hej+r0I2xJ7yQ4jmTYM/mB8DeCuP5X9MHsEWys3FbvD2a9Ifx6ltRE1cEQ
         1MZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435212; x=1798040012;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C4dTMG4ufL5ju2CmqBhGuaPcR9m/rmS17LFRLLephuI=;
        b=QhLuRB++XgH/5f3wsCpGORIiZQQMx7ItgF9KVjIvUQqX/Qnfd6JyNbW0fpv1V9q6GA
         Eso26bspzqr5PkxlNUYCM3TuXksrXGhN0538TKZc1MMaDMiViquamEvu5r3t7j14iPg0
         9vN91W2jU0eoN/sK3n+IXM4CiEFH/f5wcaquRVcZt0hEoyUt3QoxvM5ssjPNDoVBS/cc
         a0lpbDOaZrtagO5CjyrlKVNUt0FTis4mkikVFJmWpJKYnLlY9n/GnH7HE23PTaHGPuNN
         8kNDKC6O9Miyv9IabarkRqVkQAsLmDFb2YnG7pifm09oZ629Upb4Qr6f1joDlhcHRVep
         YjzQ==
X-Gm-Message-State: AB4q+uHsjJUwlGv35TGFgHmnIJ9B0Dr0KI9MNIv6opZy44/sOF4IW7NG
	oYIGOzmqfNf1KgA32ViqqzFIDG74O11bVOSwEcOsM687CSLbfvOMAs+wkt/Pk0mV
X-Gm-Gg: AZFdTZeiYcpRQ+ZQkru1jjwTiFkMiY0/sKdWIfe6fNIrtSCVvP9aWOlvlv97hRFHYt1
	K1I2sUDAjkLvL0SnL4tYR7U6Z6bf9g4i61KhT8ZNiQ+hzF6dFjDsBCTieA2iokXKcTx39d9vdvt
	huIIV06A9v7BVMp2sQHAmj+PzToJF5YbyqxSS644l9EU1SV21itlC0WwIrhY0lj1DwAoBmHifag
	Kc9NhwgpciDQwj4L07nBwYnGaxAitHIKov/CGywPXWo1/+w5YERos6VlTUzaZ7TtNZ4955j4iL9
	L1xO1FxWT7pDyrim7Bd46bZGJ7AYiSULXTCdpakoEh/6TmAFYrBULZkGnfgKIvzYeT7nJ0xzdEu
	42E10E0pynsZo0HYQ+INDcB83X5TGw9uB4OQ1RkwhX1/V0BOuePGbj82NXeHbogQ6rDArF3igd1
	zHLulhFMCaVHQkEzMekCNSa1CnB8DJVm62dPEzfK+YWB6SmtutyDuBEdnSr1ssfXK2Cb2WIYKkY
	oSd3OnsKQuOPfTk4BHa8JQsEMwBMqk+iaZaokTUKs4hTz4itZhtYuaxIoftGPRIJooCSgrSXDnK
	9jI3BeKr9EKJ7/lyR5641m7qtdL3J5s=
X-Received: by 2002:a05:6830:4387:b0:864:49c0:eaab with SMTP id 46e09a7af769-866195a5616mr2987335a34.4.1797435212218;
        Wed, 16 Dec 2026 07:33:32 -0800 (PST)
Received: from [172.17.0.2] ([52.154.140.247])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm5879635a34.11.2026.12.16.07.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:33:31 -0800 (PST)
Message-ID: <6b22af4b.3e00a709.65fd9.df88@mx.google.com>
Date: Wed, 16 Dec 2026 07:33:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3238508404935148640=="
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
To: linux-bluetooth@vger.kernel.org, chris.lu@mediatek.com
Subject: RE: [v2,1/2] Bluetooth: btmtk: Move the UHW register helpers up
In-Reply-To: <20261216084352.1144819-1-chris.lu@mediatek.com>
References: <20261216084352.1144819-1-chris.lu@mediatek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3238508404935148640==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245143/

---Test result---

Test Summary:
CheckPatch                    PASS      1.89 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.52 seconds
SubjectPrefix                 PASS      0.19 seconds
BuildKernel                   PASS      23.35 seconds
CheckAllWarning               PASS      26.81 seconds
CheckSparse                   PASS      28.99 seconds
BuildKernel32                 PASS      23.54 seconds
CheckKernelLLVM               PASS      26.18 seconds
TestRunnerSetup               PASS      555.42 seconds
IncrementalBuild              PASS      24.93 seconds



https://github.com/bluez/bluetooth-next/pull/1389

---
Regards,
Linux Bluetooth


--===============3238508404935148640==--
