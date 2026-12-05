Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474067;
	b=tlT5HVh/N0eJ6jS1bp69f8KrjDLTsEJINeia7u0xv1xmfgpwYbALVes9ugZvnetrtokQ
	 URtn+gCC/KrLzdS6pn6EWmmRqyeHEzHLeJFA35VRc4c82Ry4IegAvUtmIrDJRNzLK3Z0r
	 BHCbA4gCurWy1MZfJC3rGs82I7+6bdD4T8QLypnN2/+pP3mehL4bkAaNbs1hAhuGQuzPD
	 d95bfmPxgKBT267An4MXUKcOEyQtWGI2E0z8p8wIT6/ws7fUTBFKazpRRKfKnNPumzMY1
	 fz00699XMT3rmNQOkUcqrgTEnXogZztb7izb28dbNA/XjsY2LYzl066fTYTlkNnf/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Qrb6MNOscI7a6dRgSKG6Fg+qTEvl/5diSACJsTOZDQs=;
	b=apFPCXXgMbmEwGt8gI/DA3LcIOSs6BBrIu61yhhCEreXjHMdRe3miBueGSx/GtwYR+pA
	 7Nnl/stjCavYZV6S/rsz4Ggbqo1dCbGZN5rLsnM2LQuS8hFtWziDIZ5saQyPAJWBF5+9r
	 g7dpwZXSk3p6BI7NB8CCUqxi+2ClLthtZsnedeQy8WKCxV2AnHvZEscE1B4emueXxEadE
	 AzRknFgOVUDzMnKPSy6NbZjuu1qwFKTrrVRvkhlLHMVx6771tcXPfi5f9wMDmakkxOrrf
	 rkvqr3sGn/amrcIR+CPW0RhVu67ihfGwQu4iGtUEjiTjXjIu+5jJj5S7lLE+8+Tk3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTjrjFkK;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06A2606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 12:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTjrjFkK
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a440c3a02so166985085a.2
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 04:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474066; x=1797078866; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qrb6MNOscI7a6dRgSKG6Fg+qTEvl/5diSACJsTOZDQs=;
        b=KTjrjFkKtka12N/vddD3+BWAU3pMBIFq2nIi6rx0zOPr5GL/ay5NxAZCn+qB2QjswJ
         U29edTvkC8PqYAB4Jko0Klq3367Mr5lUYI5yeQFkUNcJa19fpaijgf3E6uvZtNbZzv29
         JlOFQY6EhDSiLDmjawmgDz2F+3fMJaTt68Gv2WgCT3JPeM+Y8byu9NyxBluT7Oay48HO
         2ZUi+LZW7PTb8i4pn9+fcprUNlJhpduqGw7O+B/ieGHQtak8UcWvXeOAfIach6BYMpb+
         NN+tqWoi7m9dnMet3DqzNRB3FWgEYYn8R1BHjaNu45u671eQA9C4mRiy9LkJy18ESJR/
         H4WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474066; x=1797078866;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qrb6MNOscI7a6dRgSKG6Fg+qTEvl/5diSACJsTOZDQs=;
        b=jP4zdzxBFSABVI9X5RevY5Qh9DA3uCHFW0T+dLyTwfhOHBKzsVr0IxJHZLhHxIfE08
         QZ+BV9dVMp9L7A1lBKaTpIoXQzN9NmNsCUdyDXCEwg8mC4rTlNXIgGm/ej3hsxYLCw5w
         ZM6Vgs3+gVAsm6UKeDKUFsQQVDefRNI/S0AkkEzElzrZr0+3Bdw1Mcjr13ny3kqn6Rj8
         0SwYa/RmBlfyVvy1OWlFGrtoH/3xbvFIMIbIaYstaXy0dLWkYVM/cfBnpdxsEj1lqMWF
         sKlXYXWQgkKmQzHy63AmSAEKkqz7QEE1HbLFwZC/TRDUKNX8uBpGO+Wvub/NBuDLn8Jg
         MKtg==
X-Gm-Message-State: APuU4Z/vuaWheOIZqPyYfsrZooE59I9xOjTKJ7U4F/wX62Rip1LtwZ4Z
	5CD0ZWQSo43jRKUHsp6e7THVBSqFHMTqA9RBj8lLKTTcM0nSa9Pk3CmjcAqWiA==
X-Gm-Gg: AZFdTZdsARO8mrl7NupPoZLVvViRw5YSd1Z8F+8pB6mt079bouta8VxVxBiRAqQBJad
	LhKPrCgdZ+fkuv6Vr3PwK0H/gXpYq+vHK1tJ5/BoSbJ9azIWjEyuV+jFsC9HtXGYPSytCJ5DAaY
	1lBFn27RZDUrMIuS6RaUc8naDSW56+srr32XcYaslOjwPSOAsCKs/r4W+QGanKeblqgXyUwFjYF
	N9DMJW/xpdvOIk8EHx+SF/E4jOTtzg6u05AH1QH2tM9C9OX9exlE+GPAagznsI8+++UoNWuoJSS
	USM4cYCJ8e5fDY99X+Nn5xMh3EiL/y+j/8WiOs2qOGkuo2HxKAjQWYCNDlLcnuSjOWQzfrjzd/s
	xCV2kgAYN3f2lUUABQBEqRQGyApWq57vRf1faF9uuLioImmu9PsB9avwh2jRq6WMVT6djdhyMQn
	RhJP6tIfndqibJRrKZkJjm5d4soEzDsS7jHNkJjiqHN441WKAlL+d5LsMNNVv7aU+8QpOlCHbzp
	dC4+p3L9ZoXnQo81+hSF8m/LQK8y/kqSIVhcFt3DjPeIIjZuyOJCPb2xcYDsso=
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr794739585a.45.1796474065746;
        Sat, 05 Dec 2026 04:34:25 -0800 (PST)
Received: from [172.17.0.2] ([172.214.47.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4c613esm464804685a.24.2026.12.05.04.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:34:25 -0800 (PST)
Message-ID: <6b1404d1.3da936b0.264657.666b@mx.google.com>
Date: Sat, 05 Dec 2026 04:34:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6361049530612346558=="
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
To: linux-bluetooth@vger.kernel.org, praneethb2002@gmail.com
Subject: RE: Bluetooth: fix an ISO skb double free and coredump locking
In-Reply-To: <20261205063610.2523018-2-praneethb2002@gmail.com>
References: <20261205063610.2523018-2-praneethb2002@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6361049530612346558==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232702/

---Test result---

Test Summary:
CheckPatch                    PASS      1.49 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.67 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      32.31 seconds
CheckAllWarning               PASS      36.20 seconds
CheckSparse                   PASS      38.86 seconds
BuildKernel32                 PASS      32.50 seconds
CheckKernelLLVM               PASS      36.03 seconds
TestRunnerSetup               PASS      776.53 seconds
IncrementalBuild              PASS      33.17 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[1/2] Bluetooth: btusb: Fix double free of ISO skb when reset races disconnect

35: B2 Line has trailing whitespace: "    "
39: B2 Line has trailing whitespace: "    "
43: B2 Line has trailing whitespace: "    "
[2/2] Bluetooth: btintel: hold req_lock when triggering coredump

37: B2 Line has trailing whitespace: "    "


https://github.com/bluez/bluetooth-next/pull/1294

---
Regards,
Linux Bluetooth


--===============6361049530612346558==--
