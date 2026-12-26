Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245972;
	b=yjigoXr27RN1rNoltcv7Or5pw8DURUK07lOozSiWNMVwFaI8wbEbSPBEHnkd2IBokiLC
	 lboFb8q7pvYBoTIxt51icm/l2JpqN9g29BSIgX5kZ7po+/VWYquga64qky/JAZXfxhMu4
	 Pov94vmTjcRHlHwLwR+uM/bK4qo0VbuqzNfzPbkjifdMjBSYyKr5Ww8AnZffqfn7dMabq
	 w8Xj0Mr1iPxnan2VV5A8vOcwBmVmnhC/DJyQV3EO9LmI7xsMXAm87Mt3ZxBeCPbAZshrE
	 cyv9uOJHJYamX7pSR6Jw+SIZNTSoocjANpUVrG3w4R6XB6Yy2yC3GOtp37VWGiCs66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=583zNwETARakSPev4q8lTjQe/kmvtZYfP/SzfCruwNc=;
	b=hFjW/IrDLsUmt00Jau9MKBix2wJJnOm41EnFCzlxutdnN5z5tD0Aeps2pyHRaMVv483+
	 0Bps33CSJOZZ2xEtRxJaw3pcixS63U5jKwI/BwZAnsSutjPjBWq5AhJC/1ohFgIHKhfYX
	 0zoNPTOemyylTjyTisXFuTpALAr3Knn1SmpLONSuYd3Zz8e0qojcrv3cU95gkjrv4XCrP
	 wb+3+HPyqTtCnuIJetMK6N/OXvI7KxlN9kBYo5cPRgtAHjYzwRjSWKHvN4yHVcXnJ5rZT
	 XWECRNchK2xCE/YCc/kt7y/xXTeuDE1t387mTqPAL0iuXpl6DNnWWn5Gj+J0l+H/zLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xX6GNBIf;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAF2606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 00:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xX6GNBIf
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f715e64388so23802315ad.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 16:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245972; x=1798850772; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=583zNwETARakSPev4q8lTjQe/kmvtZYfP/SzfCruwNc=;
        b=xX6GNBIfX1Am8H+NapCU7aZs9rL4ETfqyWPlntU87dBiw0VDdo2+CrWi9tle7wmnQ3
         OzXXNSzpCOsMaShYJKUAq/kfK/kBhxTv9cJA1ycxyLsbrPiuJTtfMUvQnqGi2E6uwDMo
         tIZjy7xcIUTV2sFKP3Y9N+y9SDJucvKOx85VAcMoyWdCFLS+spFutBPAvAsI3tzOJTQz
         ZQM02UwTP/ye7OMViaXYMgFhmy/OEL/SYMEfilJzRqkkzUmDmBuOLf+1Oq2V1wUF51La
         dQGfcC4yLAUAlB5YYWHo62wliiJxJr0EPRPpfDdBqivMlO+vQHWKOsDqGKUuXbca3IYp
         sFOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245972; x=1798850772;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=583zNwETARakSPev4q8lTjQe/kmvtZYfP/SzfCruwNc=;
        b=NK76KHtS1ra4e1+x6OardcwbZrfRt2N+i1pBM5aP8azxjCxWOglvrMZBvfdiAugJrm
         i/VzidGqSzMLI/7cLDRN6iTGyLBnsXm+xkFBuOx4DvHNkw4rSPRuC0+BrAdsXnyZbFVa
         Y3w8EBJ9XVrwLl4ervOEFmghdfP3mjyG1baH+PNTpfzCNVOGhKq/TpCcFO+qpdvU91JB
         fuwQ1bQN8nPD0iBtYVXZ9xpw7aK6+HyG1QMRDf6RPsgV5bNi4Ocp6bFqceF/T6EFrGMl
         SJOJ8p+N89oW6XHrRJXmtQbQac7un19Z6n7aptlTNg8A/lteDkTYdSB8sC94LO3OOXbz
         ii2g==
X-Gm-Message-State: AB4q+uGIPu5NxFbb9lB4d/xwIeIs5kZZcfwXO8iJp7XU7jnkvwfEhlah
	4YDIyVBUlsn6CeuydXBJo9/QF9R9TrtMhpsFcelkwdRqzQOaWhRqgmjWw3ui7yr5
X-Gm-Gg: AZFdTZd2qlW4wFTB5FQ1KaRqQ65e0iSG4KGiJhgAmJt1731aA6ymfEmpykUncxA5n9L
	l3J4n+5+KpT1ggYcwKexQHuBbm4bra76cJUIZCj1C+wZx/Cfyas8aZwG+1HpJBdOdK6eCzZtA9G
	/Tz8yxz0L+adsFwRlfjQzqCRMoeZWxOnRPjRm/shPpmZUm/UL4AHaP3lfJDQsmsRHeNjWh/Xi+W
	kaxS6QgCH1bFycCGsIYmKjLFelY6yGIfiiumnBojcGS5guXOBiqlokdwJG3IUBzcmSn9sMvhRR1
	y8h4vW0nbZJI7EupEfAHc55ArE+Txmtj5dj9Ft8MXquObE0hkaamdj/9oFuZoAphnVk2wIx4g1s
	3aOO/brXOAKs+ohGbflIyXMGZwz4utEKhby0BNhvLzpi+HXlH7JZ1z2uxXX+h3Ci0hqwcb5428h
	s1EiwYKGfKqJb/k396ZujZkns6KAhGf9nd4HASZbJ2k/ljTuSiZLEixvXcGA38mMb3TMqMggQV2
	Ku2Ow8xWH0zgdDL/Xxlnf3LPWvYBJ8mMdnd+z2gosj0uSOma5AR+C89sZ4ltgVeYpb54v66FFjN
	VSqJ5/s=
X-Received: by 2002:a17:902:fc85:b0:2f7:7005:bafd with SMTP id d9443c01a7336-2f7722eb4e8mr123874765ad.40.1798245971759;
        Fri, 25 Dec 2026 16:46:11 -0800 (PST)
Received: from [172.17.0.2] ([20.9.173.136])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm139525535ad.67.2026.12.25.16.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:46:11 -0800 (PST)
Message-ID: <6b2f0e53.5f92690e.26e8c2.cfaf@mx.google.com>
Date: Fri, 25 Dec 2026 16:46:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8745299327385215306=="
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
To: linux-bluetooth@vger.kernel.org, dowens@arescorporation.com
Subject: RE: Bluetooth: SMP: reject out-of-order Pairing Confirm in SC mode
In-Reply-To: <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8745299327385215306==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253962/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.60 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.22 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      31.99 seconds
CheckAllWarning               PASS      35.62 seconds
CheckSparse                   PASS      38.05 seconds
BuildKernel32                 PASS      31.44 seconds
CheckKernelLLVM               PASS      34.60 seconds
TestRunnerSetup               PASS      759.67 seconds
TestRunner_smp-tester         PASS      5.36 seconds
IncrementalBuild              PASS      28.91 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: SMP: reject out-of-order Pairing Confirm in SC mode
WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#163: 
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>

WARNING: The commit message has 'stable@', perhaps it also needs a 'Fixes:' tag?

total: 0 errors, 2 warnings, 0 checks, 88 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126493.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1450

---
Regards,
Linux Bluetooth


--===============8745299327385215306==--
