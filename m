Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719989;
	b=UEF9U/ZXngbj3tN4az5I/C3xY93J/UQrgy6PsNVcI4mdWSIXg5Q3i0EKjmYAXtxuQBSe
	 YcTMYYXWBjBotujULi37BZJAt4EpW2yMeNJTGdEpeNvjMoNhyXHMbRcx3B0vqttcj3sH/
	 unhC3Iw2wYXGF7m+BfYsR+zWtY7nxP1zmpxLRgghz042ELDZ+eGG9XqB0A36v38vn16tr
	 TkPXlEGtabA7HH2anbkmN8hUbHCXE1uJU0QAEolFG8GMy2pGv49coR3iPm7A8YH9rr36G
	 3rLU7NsODUPIFQcEIm0Hv/Np4o8D2NyoQuyquTYHp2jxmKZwYfkYwJHfkSTqdkTt+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HlIVS6Fm9kKPDPv/AJN0ENTSAnkLx3sN/9Afhbnc/dw=;
	b=TuzLvRg+G/lyjLganJu7zkiGfaDMaH4XBSyJd47e4KLvzmqxWFk73jK97AGlDDilapNW
	 tVSKWUcCfJmseHZEazFGtrhsllnbL7izRfMlNt9khTN8SwyMWtpdwB6hoYsCwSffPTSDM
	 w16vSHSlO4DRhgTAmHp7o60D+rs/uv4pC4bzbp6S3pOEaPyuJ1H4kbNtDUiRBd67fqENn
	 5UJR4yd21qyNlutlSs64RZ3OBsTBmQtdhTACFtzLjx4O7iS5ozJsHJ12YmduPBFhBlBF9
	 fAC4ucdGlNv+1ltYsrtV23Kw8ArGkorP5Ga2D1dy1wuFPU4vcspS+STk9JuCYt/g2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOn+DQc4;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD645606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 12:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD645606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOn+DQc4
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8688eee9e57so259432a34.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 04:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719987; x=1799324787; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HlIVS6Fm9kKPDPv/AJN0ENTSAnkLx3sN/9Afhbnc/dw=;
        b=eOn+DQc4oghp1auHHFKy9SczVi4AJKjAt230EU4sI77ZRR2BGP3BpnZ7oDzm681d6P
         AeXfNVrlZez89noKVHO0KfmftcKsGqdWivWGUxv/sWkdx07oCZrcBDwrBT5Yc5KH++wb
         i+J7EMmnKsuWgXeKatrVqbe852TCEYkrR4kB5kqSc058eg4Z0nETcRWvc82/NcYMf7hd
         YYWDxUqk/c/qAOvqi+nrEPjBbwTlCr47QYyF7X3ALINlc9N1vQ7cvWd7PxgIq4SUd+Dd
         sZK9zfR3ZUQWlcwbeMIS+QkXAOyrlphRT1CMeKzRXEMJusDfhgP8iL0OrnSYo5/uXJpq
         0brg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719987; x=1799324787;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HlIVS6Fm9kKPDPv/AJN0ENTSAnkLx3sN/9Afhbnc/dw=;
        b=ePKMYjHZyAOj2tUHc2qcDt1LiGtqlkeImIRs3leYarL2/cRDrvAnS/fafGQpJFmlOr
         Q8LUhNLuMARnWhsPwnO7UImachp5NPO/c+i3trSYkDaL9Oc/O+4g3kYZOp5kxeJ/uGXh
         suKoGv5DJuBVNY4oKZgFKb126A7+PuNxhBTSkEBjGIfU5psgfKtGGahqXogfbPdibuxz
         lliSEvlLN9e4RIVmffBbld56Zc4BJ1dPgQGjY7aglhe5k7lkvQcWoi5QoLvHKqqgyb7d
         FBQyKMAjfRT8rCuhcP2gYwBcqZULeQHdbttG/omVf/F/mDhfiL8l7frkF2rc3G58diYk
         kArA==
X-Gm-Message-State: AB4q+uHt3Gh162nGFQW1KEXd8i676ij4lHbeg75zwsVifOO3ON6ZzNWX
	wdxin1Qe1xK1/vakRyUx6S7pDiTX3GRDKMvqsmMiqjQDXaMxDKFZAxmHsoZpOQ==
X-Gm-Gg: AZFdTZeeV6m5l8HjNNEOKe1C4MkrmNt71HcwaYdPuvHG8MRlMJSk/HyrZpETSahRjNM
	mzwNVQVAdEI4eNcObmGmZ89Kc3jj748ZMMgSlPKL8tKxveekGWWa6PRhocYFkxnXNRlNP3ETxTm
	rTQjrvsNKO13E9CFF7B4/0hgXlmLUb1cWyhEH4LzfincJrZ+UgkrYaKYwykrZB/UlKx7RxJJH3h
	U0ENnzhfmdwL2pdIltOC9/zHv/yCHurSP9PaNF9XyyrdOZyjJ+shFj0U90DlPjZCBz1NeNipW7w
	e+wIB1L32Pc5zi9mBReC/Z47g2ZHkam2J4cp2p8cE84OazmffAp79QMYI1E4mYPzsiSS/LBhHzV
	AQIiRVi82jpJAw0YYZCbBn7Piopo0GYxYISigAsO4CRHnSPJ5Um/6W2dLGZMecZPAwNyqH7Y5vP
	R62BHetj1xH6jwL8f977QBJf9gMDnaXYALHoiyKYH5HZVSahZ1OTJIBr43dV9hkNSzxMH3hE0L2
	IE3e024442AZ73INjEGmwyy4aYqbVqvcj4iGg/ar5On/QWdwoE2Crza4LrwtL9hyUxXZpQXjAaF
	4QX9jaPZrMXKyKHyYdaFOi7Vt4AdRnA=
X-Received: by 2002:a05:6808:5390:b0:587:5249:5912 with SMTP id 5614622812f47-5899cabb9f3mr23183672b6e.35.1798719987521;
        Thu, 31 Dec 2026 04:26:27 -0800 (PST)
Received: from [172.17.0.2] ([135.233.102.53])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566aebd81sm26062582b6e.14.2026.12.31.04.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:26:26 -0800 (PST)
Message-ID: <6b3649f2.321a4155.41733.1d53@mx.google.com>
Date: Thu, 31 Dec 2026 04:26:26 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0605310707885077387=="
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
To: linux-bluetooth@vger.kernel.org, jacopolabardi@gmail.com
Subject: RE: Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
In-Reply-To: <20261231094322.145804-1-jacopolabardi@gmail.com>
References: <20261231094322.145804-1-jacopolabardi@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0605310707885077387==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257739/

---Test result---

Test Summary:
CheckPatch                    PASS      0.61 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.29 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      25.93 seconds
CheckAllWarning               PASS      30.07 seconds
CheckSparse                   PASS      32.21 seconds
BuildKernel32                 PASS      27.16 seconds
CheckKernelLLVM               PASS      27.72 seconds
TestRunnerSetup               PASS      584.69 seconds
TestRunner_l2cap-tester       PASS      16.40 seconds
TestRunner_iso-tester         PASS      12.12 seconds
TestRunner_bnep-tester        PASS      3.05 seconds
TestRunner_mgmt-tester        PASS      85.79 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.41 seconds
TestRunner_ioctl-tester       PASS      4.44 seconds
TestRunner_mesh-tester        PASS      4.33 seconds
TestRunner_smp-tester         PASS      4.19 seconds
TestRunner_userchan-tester    PASS      3.12 seconds
TestRunner_6lowpan-tester     PASS      4.38 seconds
IncrementalBuild              PASS      24.35 seconds



https://github.com/bluez/bluetooth-next/pull/1483

---
Regards,
Linux Bluetooth


--===============0605310707885077387==--
