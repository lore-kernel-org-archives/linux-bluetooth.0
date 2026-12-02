Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180126;
	b=BbgdUU5rxcUK/4RGaVXU7s/GsRJ6Py0+n65OgmO96cFU2DoSw2OYSvQMrRp4nW6ek24T
	 jXsjVa6y3BnyoGNAKgRzhIIQYG0Fa/yhfPyN9aEuR8UClaVhS66yr9h4gAIUhks6LZUFy
	 xrqZG16kqfN2IPTb92em2TZprETHmblKhBYINdJQbUrelR3/xQP/GIqrw4xeM31iJB6IG
	 7a3LdidouxL4FgHOGv+GfnDP6qWQYylcZWFRF71bANKQ+tXjkNL7z7VhT1Gnyol9NGl/3
	 r8B2k0GjtidHpjHmmIKt30qDoYG4dmPHuBgbsQ62ef90M5a35G9NNNOu/YGGbnUk0DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=bdIXhwHIXMEX1Ui5qQrDFLgglS8AuLHWx/OUNxUM1J8=;
	b=K71ypBC4yoZm20uTyF9sACpCSnzPJuOlRdAMoNCUe58HEQCBAvWq21Ezf5J3WNTsDwy7
	 CqXLT1lCklJA4O+bSzif2de7hQX9lLJyMoh0gKzknHxlUaOL8zxmN02uWtRszNNnWDCMT
	 YOqP/JJJR/kwduyXievm0ww426tsTLSNTaFSt4icRfJrcUYFOgIRkJnVNTWVf8IGWVvzB
	 OEzdBr9oLBsa1S/lfj1e3WVBBvG1q943IoGaFiUjdnN9JOgK81hk4gLbrECNsyrhr9INL
	 bsp3SWcbJ2kqYy78bzjarIeoVs47djOzioVo9GQwGZ69Wwhr215TZiubcIuJ+4WnwWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtRMScp;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B04606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 02:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtRMScp
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-843b6f8e2c7so11239158a34.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 18:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180125; x=1796784925; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bdIXhwHIXMEX1Ui5qQrDFLgglS8AuLHWx/OUNxUM1J8=;
        b=GdtRMScpwkoYRMZv4rxt1a45li2tFQRXf8o4vR5hAUxQk/JR7nYnWyRdRb7oiXsUJg
         xX3Fi4sKIWJ+iAVB60WueC4omKIiIGTU24pkSnfalkI/xdRMX1Ny5SrkYUrZ0UQtwqhm
         sv7b1cFDWQ784YVJX4/+S+Z4GPsPsAHF16Q48cECcyxem/9L37fFqgFlhGBoWmfYixXt
         35IKX9hbPqcfx/rKDTNkEuG936XIaDDt4PifJXO6CUlSugvlfqRpDgtmeCPi1wjzDojf
         0KLKVKI2rvNxU9cg9SUEQJqdOkVvFUx+X2LaS0LfxybHXpOfKhDLZ3sjWmLKxvfF1gWG
         HyJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180125; x=1796784925;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bdIXhwHIXMEX1Ui5qQrDFLgglS8AuLHWx/OUNxUM1J8=;
        b=s19802sNgv1he2pdhlklYvskrRlyn6wAoFS8Q9IyJozhF0NtGfRb8Wg405lM+s2n+8
         NsWd2HRM+qKn2M7jUv/7RGs5vRNy1yV6IraytqCEKDaUDMGKBgi0TrIt3r+jHjPHDU/O
         1JVoiY5jVt1L2L6WWhTmnjnNl8+cmzmG8bk3Y5BoYYP7k1WdJZBeSZ1DttpaCgi5c7Eb
         ugdBJw2cGmu0UK9IsyjQ59CvGiVTBOiwVIqyfBHaocPu+nkNq9Zbe9KKpdwi3j+lNQOa
         GwjVd+Ma3c4SNUJHOlUn6w+pH2gBxeNVegPF2t44Aa9Y1FnqLFN0ZDPzFmrs49LFLDuy
         zrrA==
X-Gm-Message-State: APuU4Z9kVSdWIX3mVJK1O4apmZunEkd6cZ8ajI6hveO51SSc3P3SagS8
	eHSRk7yMv1tbJHO91lRCcISKIJ6jqvZ1jVFaNVg6DRFDhN04rUIL7kTCDGX4NQ==
X-Gm-Gg: AZFdTZdoZVbIyuurXXw9HcIgD0jWqeRoO0lqxS20LnHmMy/lLQUR8nvgtJXZyiAlmBu
	PCDxfu58GBL3JNrzR/BaUbSxU8BApOmi4L+A6cM7ToYIYwQ/FBUUzv/nI7IBTnA4+Hz/Nsd3Zif
	RJ/Y0x9RbDTRJItWvl26O+sllT6p3+e7wli/b1gzqiGjJvhMpAwUZThXYWPjK63mO0uaE4rmr9x
	1Ig0+lJ7ndqq9e5+FruxTFyk7tkaTu9WqiCY0I194RxQpciPHQUozDJVaKHRZWGLb2BfOJ8j9A5
	M5aurpkX9ja29VvD2kEI/4YYV7TaVV/mqKc8oiApX9eiKelhb2drBr8nZHdiA8KklHEtWMv7omt
	DcrxGOAxDOG/jejHElg2CVleaRn4Qzm6L9hMLLMmsSmTxXWcFVfVveB2YaOhXEVZvd5IJ/3mT8E
	FYdrH1AsPJMV3KwAXy/5jMefINprZ57LpS0n9JyTv7TJSHlOoMbPBeVZzWQ2mgFbnj4LnenjhLV
	w7GgaSxfn9Du67SUOtpIg4hBSUYdbSA/702FVf9BsBggvnLa0aptGqYLN1JLms=
X-Received: by 2002:a05:6830:25d0:b0:862:aca4:1158 with SMTP id 46e09a7af769-86315a33059mr41085685a34.22.1796180125202;
        Tue, 01 Dec 2026 18:55:25 -0800 (PST)
Received: from [172.17.0.2] ([20.118.253.76])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168c1bc5sm26687249a34.6.2026.12.01.18.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:55:24 -0800 (PST)
Message-ID: <6b0f889c.622bb7eb.3d9ca9.0a52@mx.google.com>
Date: Tue, 01 Dec 2026 18:55:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0329495247126732818=="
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
To: linux-bluetooth@vger.kernel.org, me@michaelmcallister.org
Subject: RE: Bluetooth: qca: Power off WCN3950 safely
In-Reply-To: <179571958165.81221.3058707179497995247.wcn3950-poweroff-v4-1@michaelmcallister.org>
References: <179571958165.81221.3058707179497995247.wcn3950-poweroff-v4-1@michaelmcallister.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0329495247126732818==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1223636/

---Test result---

Test Summary:
CheckPatch                    PASS      2.32 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.97 seconds
SubjectPrefix                 PASS      0.36 seconds
BuildKernel                   PASS      19.53 seconds
CheckAllWarning               PASS      22.41 seconds
CheckSparse                   PASS      24.58 seconds
BuildKernel32                 PASS      19.95 seconds
CheckKernelLLVM               PASS      20.62 seconds
TestRunnerSetup               PASS      445.68 seconds
IncrementalBuild              PASS      24.59 seconds



https://github.com/bluez/bluetooth-next/pull/1267

---
Regards,
Linux Bluetooth


--===============0329495247126732818==--
