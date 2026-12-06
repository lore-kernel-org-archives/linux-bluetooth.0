Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522080;
	b=YZT9mNkXC0mk7YMfv7eJQEFP+R5qF4Y9qfZnkXo6QtPRuzUINEaoQzHZ1jCeVSYagYM3
	 zGER2mWLn9Vl+YRTtxp3JdVaXIN+pwgmQbo6ZsYO1ld7bUhhp6AhG9O4tvITLZ9yF8hpZ
	 yLeMobxQKH33H5wGVPDSb+kbORKW1YptEY25ZxolFgEOPdrYJyEyRwLxuTrnyBO7DI6JN
	 xuuKzaNvJd5cGk9AgNqaDeEC2HRXMOdR02Ulav+POvx2EHDkwoW7jBCi/y1YFq7DRjCcU
	 j0Oig4PwAFtEfXCDdTubtw2/rprzx1Ez4gZzpJGF0tnSH+jVlWpD6b5pfId0OGrJ/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=729GlskVzHKOMFjrF61BGs7hOjKfL4KCXUrFEvzp1HE=;
	b=242ZS8Oy5WaiLVDgRUYFciIXtbyRHeA7D7z/iTRkeAVBkOHErFdJf8EtEOitreNxQR7D
	 9qhusakDTRZ29yGUt4TN55vIk/OQNv5tyyStZeWflZoOUfNd06e8brekIWqvS+33xfyWU
	 kxT/NC4wS9RjB9aAFtYEvORnzOs4pSYC2QfJynRgDgwUC8Zj7wJuc6/Sf5QXV7+Kgf8fJ
	 sfTkYlIBMs4aYkfd075cePpIkqLWTuKzFWCDAwxdqL+YsIp4QCra2+kKCo2GxmuJlVUnj
	 s6SiCUQxywThllLJGlVnoraXzrsf3dOYQeH60eCR+tNh5ufDNj/eC/zo2ggp0iRfDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/jYPWRf";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29457606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 01:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29457606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/jYPWRf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1032909a91.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 17:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796522079; x=1797126879; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=729GlskVzHKOMFjrF61BGs7hOjKfL4KCXUrFEvzp1HE=;
        b=m/jYPWRfPaGlePKyrPYqk6ttwjLa7Tt03BDn13vARgIGnfS5PcBsM/q1kWqNGsDnvo
         AxjtL8sg/LdILRQ+9ph0ImICo1TW9riMgt9m9NNHv0B1KbzhU9ZAx4+bJnOEKfGyX1IO
         2PLiSc9twsC08QUeD4780yC3v6CKdkQ1tO+bsONlqJBX8hbMKmBtRX5aSWupVByr7wwH
         N3A2a75Qn3R7K55q6kFZ6R32Nq0JbmbYSAJsIfzAwKgq+lpbqCC5SKJ07ZbcIqZbq4bo
         e89peYNt1tJ19CDOEUj3bXyVbu9Kzi54GD0BT2/wv4xLsI4AXtBQzYz1cW2+clajXFxr
         X53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522079; x=1797126879;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=729GlskVzHKOMFjrF61BGs7hOjKfL4KCXUrFEvzp1HE=;
        b=cvjfV7a0/aqYiE9l7PExwKA2NANWuzt2bvfPERZpp4F7wS8CQBLHMPEEMoDRlwy0Rq
         rjtb6o0u44QVr7g4bB8Dw/6jLpjpE7kLiKvBj0if4B/A5E4GAoDh8d2Qap5TOw1oWoCx
         TY7rifWIVRmAUJGVWJFjiJSfNUiZa90uE24QIyoOKeJgQZaYpv1Ioh7xyWFR9FwVkX+J
         z348XgajdjGgFceQQJR0ssXCpjUz7QTGEiYikd1rQEhtgBnD2jYKECSZCxKk2dej7wAd
         M0Z5xzywYMN676ieLOsxUyb3fne59VxNm2WslOs4mQAEefvD/3O+3xyhEuF7UQMA30EV
         eBiA==
X-Gm-Message-State: AB4q+uHLDnoEvI0RbTl5aDhwuSe+y5rjWzfoD2tefpJ2afoUOYE2y+vd
	SpxRxXFWa7xbMLjCOUCNHXy5TOfCqAbFW3RehKmZ2BMdepVkHmY/1cVlvkR+nA==
X-Gm-Gg: AZFdTZdSMb5IoZRzsqGQNtbWO7ZfCQ3lud8/in43f+Dnj7UpW6C9jINnzcg8k4YCx3h
	Q+5Z8T4RB1NW9u5meVaSdJxL7SWnjnaz+mSnZAUCjTlNzRiySUsQ3L8uaJYELLycYckxBm+mIVz
	1Nqh7VU2w804OTfrYhnbJ9VruqnOEqtgwbYex0oN6OgXt9HNTHAdcMnmoWsDlLDVd7WyjMdinyV
	Kc3KUWxtRzWm2NABGIZ9BU4d+R1mZ0XOJQODsxeD+TMfG/CqrMrqq41kPAc6nzuNadmkWZm+Gm5
	RnYEaMppBF7q19rncu5av3RmM59cV6AsRLSHV5hLxv+Mmxm4PQk200SHuAERoP+QerIfskhrqHV
	bJW4k2pRL4p0HHdYOMkxAP0AJGtcCWC+voit0uv6eet4mYKnhcBpqx80aJkJtNYKPsEGQCMtMsq
	QScUkqLc03z5RqS+rb5/6JqxuKVRS0O8+WN1c1KYNYMnvDiuDKU3eCOuI/vKkEpGszWEYwhHWgH
	Ep2tDBdvWWqsawgKzt1Le7bYj4ukdYVo50r0BqOyk7uJWMzoLKoZSUyo7XZFiw=
X-Received: by 2002:a17:90b:2d8e:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b5e06238d9mr6038520a91.39.1796522079406;
        Sat, 05 Dec 2026 17:54:39 -0800 (PST)
Received: from [172.17.0.2] ([4.149.238.197])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm16589904a91.8.2026.12.05.17.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:54:38 -0800 (PST)
Message-ID: <6b14c05e.8b4f3826.5b6b7.d871@mx.google.com>
Date: Sat, 05 Dec 2026 17:54:38 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2518412727664042037=="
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
To: linux-bluetooth@vger.kernel.org, alishmery18@gmail.com
Subject: RE: [v2] Bluetooth: SCO: avoid deadlock in sco_conn_free()
In-Reply-To: <20261206003203.76893-1-alishmery18@gmail.com>
References: <20261206003203.76893-1-alishmery18@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2518412727664042037==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233132/

---Test result---

Test Summary:
CheckPatch                    PASS      0.52 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.18 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      23.63 seconds
CheckAllWarning               PASS      26.87 seconds
CheckSparse                   WARNING   28.86 seconds
BuildKernel32                 PASS      23.73 seconds
CheckKernelLLVM               PASS      24.48 seconds
TestRunnerSetup               PASS      556.33 seconds
TestRunner_sco-tester         PASS      7.69 seconds
IncrementalBuild              PASS      22.07 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2] Bluetooth: SCO: avoid deadlock in sco_conn_free()

88: B2 Line has trailing whitespace: "    "
92: B2 Line has trailing whitespace: "    "
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/sco.c: note: in included file:./include/net/bluetooth/hci_core.h:151:35: warning: array of flexible structures


https://github.com/bluez/bluetooth-next/pull/1295

---
Regards,
Linux Bluetooth


--===============2518412727664042037==--
