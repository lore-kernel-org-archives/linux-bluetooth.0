Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551931;
	b=CIPpmv9p0zzNeVHWJVkRlWfKKUorXyLJNlI/TqgIeWd9IJs6GNVKF5w/asGSiUHzg8iJ
	 GzyLPziPHhifSenTo5TPSWcmdfK6tnMHJO9J4hET22JSEVBMwle09ui60ool17Fz+3HJC
	 FzKaXLknshkcQwFELR9GAHz6srgg1ScbGpz68KoIA41EBay+C9EyYUS3sNJ3jC9kMRxyn
	 sQhU7Gzd0lYbLYBikfDNrYOoxkFQrotETGQpivrQOQH0dMSQN4hkDfDUC8qEdG8NimPIt
	 gaDBo9isr+qVryhNxHgENsLgk6g1CT/hxrDXDxiHjJWdbpzV153havZOjH7fgR1rwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3G8SveAKb3YnajrqpZLKXQofHIDhiBvS2U/INUQAjas=;
	b=0SrnRqWKnzd3sGsVBTawm5GgUIi1nSmgQr6w9yZfBAIOIVdKVNlqSdgOCJK+rcZf+ozA
	 JE3iTear5VqFszhR9mHv6Me9WoBssxh8kuglXVXOAqZXVWE0Y9rmQ1Q3d17diOMfi266P
	 YiwEMsfcVKmDp3N/KG9gui32c5D7rkfLnJCPWWTkxu5D9iXiMOCm3Qv1ITnkXuMxYxi8a
	 GP9e6n6afMtfpgHjTU4XT1fj5X5u7+r0SS/loSSdV+xHQqOIjtJJ3RCrQMcgpvPK/ePCJ
	 srdqS9WbdFOzFxP/6vsb8oRK2FB16hoZ2mi7O/2nQGaQqveQVta5/p0D+NR1hLxPGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUzx5PXq;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA557606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA557606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUzx5PXq
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f5298ef30cso12201365ad.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 15:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551930; x=1798156730; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3G8SveAKb3YnajrqpZLKXQofHIDhiBvS2U/INUQAjas=;
        b=CUzx5PXqxF/8PAxPf21rl6/NhwfYNevsOOgskR2uuKJGEpUW+lkRoodJTxVB69E/+s
         UboV7wdys75YgRDpEL6CxCPv3bOLvNwGvQCYlaKdtomzYHa5VoKMVjIwqLHdOjTL8XKl
         uyLvehh1moo+31juUB6ZV8ORde0pDgbOB050PbPhfZlEMun+7lK2v5FPOPxl4aQEeqLD
         C7aAAEmaqv18uIv54c/omU2nilPBvxyudDQrSMMr1Ts/lq7rceiMc8h/knlaCx+YoBGZ
         dLIYwZ1a1MEzvceXqjUZwMXn8lvjMMA0Pbg2yRRRWmhx3cOSJfP9NYpSZLAWgtt/Tnxm
         CxBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551930; x=1798156730;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3G8SveAKb3YnajrqpZLKXQofHIDhiBvS2U/INUQAjas=;
        b=UI6Y3BLtnXNdeU9OdPec8jxEj3zmri3nhOmHvTcmi9L28Wc2H99NoJCSODF2WTjDQY
         MaCLmiW25l07rbJhCHOXdzsfzZ3UTZgEh4GIY3vU6XzZjRZAytVx9H9QiNUCmMpX2Q9T
         cQMUfWHWXPxHRv0yOBiMlMgLLFz7g/E4Y11d4SZIYAOjiJS8ipY1WZLhlh5RnB2ZmUMo
         fXFBpn7qTk0lQylUIXpCwFomnHt/zxyDcQe4xHhRdQKhe2jh2edYgQN8dj8vv9xZCl2+
         udsLEz6nqpQ5EjjUJwiT5vvjxcNUKtCspYZfiNXBDXjBfYebG6QBQKCpZIEpncbmEGec
         ni8g==
X-Gm-Message-State: AB4q+uEg1hK4bT8YOyrr5g9pew2xMNcK/EMVb2c1Bd6oRImyCCKIlDKJ
	hFZNbKPS+CUdv+QoG1xMe/IXqD7zPkJwd2qPdQwaNeFD7tIgF8JB/8z8PGpa+A==
X-Gm-Gg: AZFdTZcKpTihrY/yv0eg7fk5AvRkeEBqETXlT+3Qtfb9k0DcQZeNKzIdCb5lUm4OzIW
	6etOTgrbEO7Oo8YjyshG+qBszXJVve4efUxvDKQQktQJuTDgs+2nrNHj0sAecanoJiHOTr4bZ/X
	fZAv7WThYNyM4Ek5wTB9HV6cECS8CbbMyzNF5OfHrEjLx3aSeS0ETzwEDwAGNuIMH88g/BxIJQf
	BP9jwsiveELKYJsbzsqIHUsfnHii3Z6zL1yWgpyACMGXtgDlror8x+ggVKti9gppZJwHoSNfK77
	YBOK/n1fkSCNqL6npqoraebSV5Epm47em6QrwFZKl00D10YfCj7V/r3NAEBZpUrdn9k6pZpSgs+
	LtXUCjFpl3MBLLGcZqx72b3pyt3vDZEGsf1sKVXzF9/NUR3Nf4/99OBOUFnbAcg/lGj24fNHBnY
	gMwENj25tY8S892ca0AsPjFQU+n2oFdb45GRQPNaBvxztoWASkvyf9orJn7pe4eIFjUhU55Jbfh
	L2BtXR/lGkBBquAelb6l+wQ7q+ORoiygYdVKH4TvmdyYNO3PqXtMAVnxpEBBRPGU+gFs5HPDkhB
	DHRFaTWeXQtBV8r8MnlDOrT/uYXqhx/ouHXI34XD0I5CqgUyQjJMEFFCf+mUtO1B2mrD+05rOu+
	1+IkG7TA=
X-Received: by 2002:a17:90b:1d43:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b9701faa37mr2760648a91.35.1797551929972;
        Thu, 17 Dec 2026 15:58:49 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-126.us-west-2.compute.amazonaws.com. [3.42.157.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm9107974a91.6.2026.12.17.15.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:58:49 -0800 (PST)
Message-ID: <6b247739.ba667c5c.123580.116b@mx.google.com>
Date: Thu, 17 Dec 2026 15:58:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8615065933654050305=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: btintel_pcie: Add TOP silent reset
In-Reply-To: <20261217204451.1120604-2-luiz.dentz@gmail.com>
References: <20261217204451.1120604-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8615065933654050305==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247190/

---Test result---

Test Summary:
CheckPatch                    PASS      3.87 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       FAIL      0.46 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      20.66 seconds
CheckAllWarning               PASS      23.37 seconds
CheckSparse                   PASS      24.99 seconds
BuildKernel32                 PASS      20.65 seconds
CheckKernelLLVM               PASS      22.32 seconds
TestRunnerSetup               PASS      484.95 seconds
TestRunner_l2cap-tester       PASS      14.32 seconds
TestRunner_iso-tester         PASS      11.77 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      84.64 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.40 seconds
TestRunner_ioctl-tester       PASS      4.46 seconds
TestRunner_mesh-tester        PASS      4.39 seconds
TestRunner_smp-tester         PASS      4.36 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      22.36 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v5,3/3] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

55: B1 Line exceeds max length (86>80): " create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst"


https://github.com/bluez/bluetooth-next/pull/1409

---
Regards,
Linux Bluetooth


--===============8615065933654050305==--
