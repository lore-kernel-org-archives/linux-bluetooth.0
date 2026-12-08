Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749900;
	b=NrkYUl8Iq6A21NR5klSzLHpD4wX0TjUf04Q3z+TcRWQxImtNuXzOqb99uPuqWFXq4viZ
	 6I/FNGAzKa3kjnGQHgeImm7DpjDMgeDTOEzBy9sP16kKfm5bWBFloF+QiuhdR/faZl8L9
	 LkCqZqoRJTqsVCBCvY/c/KJNH3B7ccIK2IU2an/JhvZnJFjAWDmo0W4mdbrC6kuF/sIlr
	 +ofbDgCVCfCmbVww161yiOu68FFCrG6k1KMm8NYWByDZl1cNTmewQD5PN+lcIBt/k+zP5
	 1MJ4MHurWou9AJw64uHzikJ7JUha4Jo/dnCnYtvQigdwcE9E+50kt8niYkaqZrS+FIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=2mLYgwcErnglelvj8p+q85ZmKBLnRhFAH4b0e5DAzl4=;
	b=T4K67YrdnS2Qk0Fog8nLQ1oF1VdLCva2ACK+aEZY9z0KNyGxh0l0lx9+gGM94UrF5bPi
	 RmQ/zZm40f0+PgdCslF1UtqHQzDv0hWTbBfUdo0NTvx7gIeJXPgmChgLD6s0/AY9/Y1NO
	 uIoeat0gtw4aI0iHgDzW+sBKISZ3euZK85/PMechelti3O7ybD0026rCsHQLSrYlQI5fk
	 vrfNHaQVd5Uhx4Tx3VGLdr7H3QZl5A0/H3pURwGYmDS4JusxBOqd5ql0tlmrs2tRphQvy
	 DKpgjSHT+m6l7Vl4eqMJo8XoXNrpo+mhdhYrxB+UtmvO9f4meoHN7itJ7HBAP88XvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNgFD7ed;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0BF606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNgFD7ed
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so23515b3a.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749900; x=1797354700; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2mLYgwcErnglelvj8p+q85ZmKBLnRhFAH4b0e5DAzl4=;
        b=pNgFD7edmn2vopR/R3R9wHIcq84QtQTbf04Mf8HnO+s2dinc40BY9UjAb/DyiJOrN2
         Isb3p5L5Nbbgspbpv7tuJ+tqIGrHHpMe1k7B3c+0LKcU7B7dlMe1Mppd0lK6fqwSwMFR
         qbiNA5EV09fcJqlX/PHEy9fCxsaR8OTz7pXDebxO4GUciFGzDS8HTEw//N6FtRvnlz6B
         GRSv/kwqWQKxzTANDywgsCcqtRrmNdx1yQFgZ7X4iTa1Vq9tsvvUc9Sru7mJW7QXHUSg
         6M/hJXq+yQ+BDRAxhkHT6BB59Rm22bg/TaWqvhNIMydgC7JwoKW5WUJQUVBlQSry+dLc
         C8cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749900; x=1797354700;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2mLYgwcErnglelvj8p+q85ZmKBLnRhFAH4b0e5DAzl4=;
        b=UTYGf3QSnvqTdGfvlNGK/MuodNXG3UQXn9+1r/JCnyK53IMZhU03HyMkv+KEeJ9vWX
         iA3PvDjzQDaH0OuIoZTV2hH0BYrjRu7LGu5/tbbI3W1QpidEgrzim5BST0HfgHEu0ZO7
         wpGfq/1cCGRE4AySajKrlJq2s5Brx7UkLxB2v8jd8Jgyu7OpIwdhpc3AV7Iz/teiun8A
         wi/MsZ4RkptPagXryrbr1ryPpZFsEcCLN9S0hGtfiEct3p4N1pjiGRAQ3dBqPAXy1OON
         0KvDbCBh42mNir5gCPgB4ODUxABs+bzHlV5vjBYXeN+w7WQ5TFeI/LTwNWLyh4dKzyk/
         cMAQ==
X-Gm-Message-State: AB4q+uEOELR/QZ/i/0BVYfPzzfRoQ8ausaaVDq3twcH4Wq0o2u2J5/rF
	Fu2TqBd2am/0txj8nuI52LIePTxmS6YgLHqXKwY5zplstaRS7f0niyDmFnu5Uw==
X-Gm-Gg: AZFdTZccreESJx9X5KzuAqnoCPI156PDl0YYBKEAzKTMobc5aOewYGMU0nlG/0oQ1kF
	rjFFVRiZfsNgS3gGVv5NQIeG4Y+rhLR/kYJdkvQ4CVrKrlaUt8MB4ZLxjw4dhXQCLmruvcspYZ6
	ixGzcB3lqMo3mcHdyEaF7WIBSceUVCKTu2UnEWKinf6FRDJ4Y6CAd2eAIT1U0F5R3MO4lweTHOn
	RUCK88RbmRJblyJBtm01N1XPRSkgrw021TtAU+ckkWyc+q0d3xQl3U1OlAJnbw2dN9aqUyDuVNL
	B8Zps5xIBYhvhs/rdqMdfs3Lip2MYRgXfulye6YG6xIfpml10N6rrhSrWgAt8SHUdnmdB/67QYl
	mOOIIZbsHcAQfEX/lPKuwWdEkemelBULigwyg44zTp6622YfK4JLys+wU293ydhzKe/GHnZz4IO
	kP4gSOz7tunb/Ks59fT+lzSuo68WZDPILRBIxFhIEDiQ0QtC9xcRnNC7qojIAGWrfYOyaQjtr+g
	gzNXcPDMjxIc0YXZ4fZ9CqO6rl+u+yl+cHjWw68jc8X4jaD+O3/U8Ek1w6FIA==
X-Received: by 2002:a17:90b:51c3:b0:3b5:32db:12a with SMTP id 98e67ed59e1d1-3b86f6b9043mr176706a91.19.1796749899501;
        Tue, 08 Dec 2026 09:11:39 -0800 (PST)
Received: from [172.17.0.2] ([4.155.250.67])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm2456254a91.0.2026.12.08.09.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:11:39 -0800 (PST)
Message-ID: <6b183a4b.b886a557.16ec0b.849d@mx.google.com>
Date: Tue, 08 Dec 2026 09:11:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7611520776940459586=="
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
To: linux-bluetooth@vger.kernel.org, leon@kernel.org
Subject: RE: USB and other fixes from device trust series
In-Reply-To: <20261208-usb-fixes-v1-1-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-1-61674379a6f3@nvidia.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7611520776940459586==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235999/

---Test result---

Test Summary:
CheckPatch                    PASS      13.57 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      3.80 seconds
SubjectPrefix                 FAIL      0.98 seconds
BuildKernel                   PASS      31.50 seconds
CheckAllWarning               PASS      35.47 seconds
CheckSparse                   PASS      38.83 seconds
BuildKernel32                 PASS      31.03 seconds
CheckKernelLLVM               PASS      33.07 seconds
TestRunnerSetup               PASS      757.50 seconds
TestRunner_l2cap-tester       PASS      15.03 seconds
TestRunner_iso-tester         PASS      15.12 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      89.14 seconds
TestRunner_rfcomm-tester      PASS      4.51 seconds
TestRunner_sco-tester         PASS      5.64 seconds
TestRunner_ioctl-tester       PASS      4.64 seconds
TestRunner_mesh-tester        PASS      4.49 seconds
TestRunner_smp-tester         PASS      4.32 seconds
TestRunner_userchan-tester    PASS      3.18 seconds
TestRunner_6lowpan-tester     PASS      4.43 seconds
IncrementalBuild              PASS      72.78 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1320

---
Regards,
Linux Bluetooth


--===============7611520776940459586==--
