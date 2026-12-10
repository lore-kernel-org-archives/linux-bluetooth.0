Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937090;
	b=kR1HQjD2fSLa0YExklfvaz3YD5CzAkBn6vfWlxA6nCLKpLb2wcPBUam/Ip1XisiGdl7A
	 wCl48Wv3ToW/IGeL+eIXxLmVda7YkjsKrGKjYXSTJ6hP2Uuaguh70WbQHGGpx709VSpf8
	 zYAVUIa3RxsI2o5cR27O8bBfOYv/S0iPq7sgUAMfW6K5q41Utn/17S7vHzH7r0ONovr4r
	 18m71syfjPB4g1CIsox8ND+OhKaZJUDkXugcoW3IavM+sVvEbia/JyslTxfZOrjMlC4fX
	 Wczq2+BNtmDBbFV5sAJ6RCHTedcMSBTMa/ym8uBRz0D47q2FSiRzjeUw+RPiVgCcLpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=U+SUkIGZzqzKpmK21ZFnh0vS61XHbkBVGnAQa41Ob1c=;
	b=rMxVdi4OBi1PKkGOEEk8yjZx/dq1M1KGj0WywuPQzapFgXVPTwenVdJLP6LLt4W94Nv8
	 qlPIasmxVqvk0mvqgVVQ2nBAxloSVqnmPUAG/fxtA3rp4L0Zm/MwBxHAG4x8QqNFjsf0i
	 WpZzM9YNL62yJG7Apj7DRXAkD64UYEwIVXa9zGF5UtTYu8LG4yvlE2Z4ZCBnG0GvUDDVK
	 paV2orC6ApQJjsIK1WJNEFZLbJxL230kb+ropzfQCM+dgbTDf5RB9yiNSixpIgooKxwmC
	 J9rah4DFLrWR7nwxAWQy4TrGumaZVd+WUH/mBVRGOwxay4JqjQrFQv+5CVD5a1H/1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlLeRUJu;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA71A606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA71A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlLeRUJu
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57728d87699so100533b6e.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937088; x=1797541888; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U+SUkIGZzqzKpmK21ZFnh0vS61XHbkBVGnAQa41Ob1c=;
        b=FlLeRUJuxc6iLtPqqgxFehDnvN2VhsKN3CF7wSWq3Av35mZFAaKY5jHcQVWp6ZH19H
         LGdTThcK1yfCVP1Q4/RR1nn9hO/0lyqFpFj0LGcAunyQNGgk2R+5AWgDRDp9dILTMSfG
         0LJSl6yOMO9gqBJQ9RxDvIWSBV1vNDmacNT3BMHrlnEnlWwKi1H8QOHLKoeDACY+6ECy
         Y/WQR6kataOh33AO24ZxyRudRylSw/r0oNFPyZl/4pR9lCGUzqC8xw2XI4oQ4D6UEjTm
         ibe6bigLMbV1vF6e80MFOkn2/EA/7C1REBiT06cx7oY6c3zftm2OtJCK/r7PTmylPAoC
         8VjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937088; x=1797541888;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U+SUkIGZzqzKpmK21ZFnh0vS61XHbkBVGnAQa41Ob1c=;
        b=HU7lkq0drjMyqCs/0vHaOxZdJui125W+oP45UtDeuCfkvsohIXpTPkokxraSODcFmQ
         D8Lyv3/Xl4Vb5SEqF50qn1w4BSNShRYWQ1VQF5TmN09NfxIQ7fmMZazVRESM/kTrSyzD
         61JAfonKlmOv9c9KE1BFcJHR7F686Wc54jI3XAjQn6tPygTZWkv9StHoo6bIQ2Qb70TB
         qJuqiK3zrXwOzacq+yw8QkCQEG4iNOP08EDyL/AKwKvB1RP86o/5Vx5x7/Zb4Shr6zeN
         KTLKIgeINSu0TMp2abtZWvEL7sw8QdnRK7dMo57Spdi2I5+4JUMf4d/Vx9cm9S8i1aHQ
         q3+g==
X-Gm-Message-State: APuU4Z+XdLQjEw3hboQKby4bvbsZl6nL9Pvt6kqnz4MNARBZt69p0rcG
	/TcMHvFoM53p+nG3pKMkBBS/H77GrGOCHFlc1vLuq2e7B5HzAI27SQ+TUMhmvYac
X-Gm-Gg: AZFdTZc/AiYHu4qMX6gL/UbLQqp7Zt4y2Bwb9hKAYMzUspxKZIGX0axYLvnZvorPbT1
	8iEP664IjRhQDF0KQKbGSq2Dewv3SqS0nMmRieIPxFjmRwVEMej1QePxr3otkF1KV38RjgW+Seh
	bj2vTuG384Mi/cEiJFk5ZYlMHqGgsGAqk4LSf+ziH073Wd4mGf/pMQ5FF7S75f18CWdzqzuuTT2
	lZPh5U2weTOk+1vMvETIGWX9YMTWY9Ylpb8vi0j2HWYyJioMeZJLAIB2R3FgfC9z1oiaE7XtfjI
	X2xo40BSKKoSi4Vht5KOPIm8fxnh3v3FLElHO1xa6VWAIcT8Xsts0vzWqdG1UMxCxE0ka3+jfpm
	zVgfpYVNKBD21O2duaJk5IcsvQGt3ZgaOgjC36yt+Dkfi8oXNpziowM8wf/0ckS8466D2rUxW3Z
	WTnvyc0Nwzq9+4WYH2TMOANWtcnA2vcNQyFAAAQvUwKNtTLtwFp4xgyQkVzQyaXa84JGJ978Lyz
	6J7Tz5EeJCY9I7aSQn2HrHqBHb07Mpgvs7kWuKIrwOjlR/iG0CPNZqX903I9FXY
X-Received: by 2002:a05:6808:6904:b0:504:5fe1:c8d4 with SMTP id 5614622812f47-57fc63848bemr652016b6e.59.1796937088572;
        Thu, 10 Dec 2026 13:11:28 -0800 (PST)
Received: from [172.17.0.2] ([172.149.48.169])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc948457fsm76215b6e.8.2026.12.10.13.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:11:28 -0800 (PST)
Message-ID: <6b1b1580.5f2b1e0d.3039ea.05c7@mx.google.com>
Date: Thu, 10 Dec 2026 13:11:28 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4181035782084607141=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Bluetooth: Load LE connection event length hints through MGMT
In-Reply-To: <20261210190935.259218-2-cochcoder@proton.me>
References: <20261210190935.259218-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4181035782084607141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238961/

---Test result---

Test Summary:
CheckPatch                    PASS      4.64 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.61 seconds
SubjectPrefix                 PASS      0.20 seconds
BuildKernel                   PASS      30.69 seconds
CheckAllWarning               PASS      34.41 seconds
CheckSparse                   WARNING   36.82 seconds
BuildKernel32                 PASS      30.03 seconds
CheckKernelLLVM               PASS      33.47 seconds
TestRunnerSetup               PASS      722.43 seconds
TestRunner_l2cap-tester       PASS      15.38 seconds
TestRunner_iso-tester         PASS      13.09 seconds
TestRunner_bnep-tester        PASS      3.21 seconds
TestRunner_mgmt-tester        PASS      88.66 seconds
TestRunner_rfcomm-tester      PASS      4.54 seconds
TestRunner_sco-tester         PASS      5.60 seconds
TestRunner_ioctl-tester       PASS      4.67 seconds
TestRunner_mesh-tester        PASS      4.49 seconds
TestRunner_smp-tester         PASS      4.39 seconds
TestRunner_userchan-tester    PASS      3.25 seconds
TestRunner_6lowpan-tester     PASS      4.45 seconds
IncrementalBuild              PASS      47.00 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1339

---
Regards,
Linux Bluetooth


--===============4181035782084607141==--
