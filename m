Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128614;
	b=Gwd57WgR+XrCVzNEB04lm8JSO5Cf2aNL5pOyytDrX6xZ2kEgP7nnF18k8ZGaCHCTktWm
	 ctjUOSTRRKXSeW2N5drcRHyHRtsILDc4R10X4PYy+eT/jyEj0IGbacQtvdxNAWBcwFcgR
	 rLUBvu98qBGNUi13bwNO3uGACA58dDL7rKT+1ok+whuLzd7F+L5frpIUduNsfL8TnLwLT
	 r5VfrU8scyOu4rfQJhpGhnwiajjp26pw4k/IAfaaXPqOQcEjEQDmq5WrOy70k0ZDz4i2O
	 J7tlOdXFLcAoA8pTXmbmqo50TmGFVVQDivquI2LYW95YAIATwWuYEL7Wc0JCatMYdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=bw7cW7foP9DMwMsGILLfVkILot2b+Evx0HcKblgoUes=;
	b=ePaJJLDNuV/A8tmD4DXVYZRi4vW1BrvYTUjIVyKkSWfGznzGN5Wl06roX+WdptJzCbP7
	 YyMqIUTGDB7ESlmng1GhpUfrZaFC9OZ7qTjqfMvItwqMh0MtjcXok1B4dOwMxEKaYrp/5
	 7s03uM0zRfYDH8IBk3C9KuG5A9IcUSi/Dq5mqKE+So4GVaWVOveN2cpml9BLwjl9maaOa
	 +LlTqCa7EJvjgUjgUOvKfXOJRhk9X0XL9C1BucGuREkSXXpNfvWj7jiVHIcYfMOluiRmK
	 NE/UGkZ6zjx8RNudAP6rCdbmBJXJ5z+pZHo/Km0aKC9WXUe64R0naC1KOBPHD4hH7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPtWctIX;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A75606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 16:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPtWctIX
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86288992de5so2204384a34.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128613; x=1798733413; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bw7cW7foP9DMwMsGILLfVkILot2b+Evx0HcKblgoUes=;
        b=zPtWctIXgPqdDg0vnsiNWTt6TgbLy328oHHkB7KtUO9/fP7wvb2znGn6tTqbS6PQXV
         dt5TQFFWqSAeTsvytcRTMENHWsbBksgzKKmefCAzspQBKR6jf4GsD+eUFy+Q3+Jii/Wv
         i+2G7HdV//apNrpaY5dD4XpZjwzD0Su9TcW2ogvEZUOUEkdBGIZ82+K3ayCE2UW04y6N
         HMewzVE2lM8teXs2ewX7Z7KyY493t2nkpqCjL0XSLP9rB4cAmfQ7Yy71kjCc22kgmHAf
         usYA8KkJ2SGVI4QBg3qYG7pyQF+L9ducWt7xWUe71ebbRFTnhIMbefgZFhcZS9vu0ayO
         Po6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128613; x=1798733413;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bw7cW7foP9DMwMsGILLfVkILot2b+Evx0HcKblgoUes=;
        b=de2nM9sSXYxPtNt11eI/8ICHXQwZ8NmLwB3+fjgo2Fc9H2PIpT2vEsVSf0t5rImwF8
         1n8Rhx3qDXhyF3pzH5n6qQfXhqY26XD9YO24jcepftHsWTNzakZzFQdWx7TahlRFqjlZ
         UNrbPCKTjgCRTM2BBMIdOVHUfY+e3ZAo5fiH7+LWgkaHdEPfS4kGOzt4dLJ7FFer6WFR
         UgAtQdVeLazlKIL+WkZGnOrn22H4gTLHCodjrhbyQYaVixgvrxHdGmWHFCn5nhtm39OQ
         BTlbb/u/hpqsqlVx3R0pXU+r2n7HL/gCbokP9lCwLWLEXpdVme/z6PqmmUpEPV+IJd92
         87cQ==
X-Gm-Message-State: AB4q+uEtwXqr4UHvu3jxy9LgZSvb/Pfu9dwoKr0yEK144AxfGHQSl8ac
	bWZyxvFNHJsiOwrLxhw8uPFuCH0FM9JQT7QnvBlZ7qBZAUUixP++RnINUuToMFVa
X-Gm-Gg: AZFdTZd1n+i+0M40LbZWPTpYxuulhw9kCgQyr1K+BPWyT1ZPqWew10pFnC/DZ8eHdg2
	X4kfrtNrRbojOwv19mOGgoji5et70Yiez6Kgpo7pRtsVpB7/tnjmh/mxdc3dbIva+WA7V4s50yN
	JZ/9xIe26rNE++yC13JjpShJ1tcW2UgXulDIx28njZ1BvcEJnoUkunRq+ELDKNKKesjtKBJQupk
	g+r88AhBKToyjkvCvXvq4AXR1x6j/sUbynVELwsCdiAbKwpH2h8xIENwRWBX074e5CzdMoVMv8p
	VNLfkn+A5UeaVvm+fb3r/IdcWSAcDnKZhkgW8xH7RDR7WEfeS5PqkF/BdWBVw/QQku3GywVnu+q
	/f+Fj+tcwQfXQaKXYXppcYLR07vcGExVSgxKdTAx5k8j9P0nMT0O/Z2f3vpjouwr0QbNO5Q95xw
	LLdLBG8oL4aTU4aTgAyQYW1zhR1U1bR1VaDIDQhDW12+hPNnOcEL507fpvNYHYqMopl95yUzhhI
	Bqn/iOKlQWlX4KeLofiVTG0e2esKsdnyYQZVsHAGVJMkJPznUt23oyKLLO4ageQnvfmxd0zDMd4
	oQSk2mkyjg==
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id 46e09a7af769-8667b50c24cmr6658883a34.25.1798128613163;
        Thu, 24 Dec 2026 08:10:13 -0800 (PST)
Received: from [172.17.0.2] ([40.124.167.181])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm17351466a34.6.2026.12.24.08.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:10:12 -0800 (PST)
Message-ID: <6b2d43e4.54bfc450.331a40.8405@mx.google.com>
Date: Thu, 24 Dec 2026 08:10:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0066978727148472089=="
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
To: linux-bluetooth@vger.kernel.org, junlin.zhang@oss.qualcomm.com
Subject: RE: Add QCA6595 Bluetooth support
In-Reply-To: <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0066978727148472089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253013/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.76 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.58 seconds
SubjectPrefix                 FAIL      0.20 seconds
BuildKernel                   PASS      28.13 seconds
CheckAllWarning               PASS      31.98 seconds
CheckSparse                   PASS      33.80 seconds
BuildKernel32                 PASS      27.83 seconds
CheckKernelLLVM               PASS      27.99 seconds
TestRunnerSetup               PASS      662.47 seconds
IncrementalBuild              PASS      27.50 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v4,1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#208: 
new file mode 100644

total: 0 errors, 1 warnings, 40 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15124134.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1444

---
Regards,
Linux Bluetooth


--===============0066978727148472089==--
