Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517505;
	b=c63+tvjH1CkmtmymxegHDFg+rPWkY9spe9xT5EbskerTNJ11igQ847OTpY1qKIIavoBO
	 FVSrE9a/jibAcTzDUy5JhvhZ+HsIFWMGWz+LiF+N9mZUsZoJI3oAmXcfB4cZdXzildNNW
	 xESKM7Z8pgw+OULlrMmFWg/7ewCyyD4e9JdtZQ3C0wJcX1Sr6oQLXKeze77uKudW3weET
	 YR9YjtSatAxY1A3CXiywcxZb5q5FP/nRNHtv8FxayemiykpSlxFxOFQLuMUnEJ8PckjAH
	 gHUn0VCnPEOYJ9w4fFGm0fT2oLYR3B7Hst3Vmv6/bltRFSmRWoOGlgCKO1bSGPUhaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=pcbopZyFRN9nl+tXSD89TeYvDacCLOiGRVnpm9Qm6S8=;
	b=mdltkK1SOuS7ahrDnBS+DHiC+RHUcx8fqe3GvfjkI6cpgAugByq1XWEfKng2teQLqzX0
	 Rk+4g3g6aKdZWJYgzSPD6VA+aD3OkLiscI42ToQGf4PUsGSm79XgeuLhci7eH98CgF/TN
	 RRlsPJCZEsUMyLK4tdgbo8Cq4sxmhrfQfb2F3jpt5C8WdvSa4+ERQY2PW43xJ9eVOLMiM
	 dAx4uY+erc9OlYbwVqhWOH8ogxo9Fk0Bv3n5xN/79C+5xuENhVxd7Ikf326u0ks1+vlil
	 dJQb4NFAMlzs3dWgTzg++7z4cqVchckRQDEX/tAQuQCo+sePluh2VHX9I9E+t+v6dNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unX1rYgc;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71321606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 04:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71321606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unX1rYgc
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fc7e8596fso63843951cf.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517504; x=1799122304; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pcbopZyFRN9nl+tXSD89TeYvDacCLOiGRVnpm9Qm6S8=;
        b=unX1rYgcBllXkxwIm3ZqfO/34p4XMgua1xXB7BzbEUCvjHDWAs/zyRCbDXKLNFR5A2
         SepVEI6vStQozR/wUIzoIsrWrXSiSFsNq+KiHaw6og3RMlT2HkkcODPu6nzGKHcPEa1k
         ltS0lfYpKGahPUxC4g2LX93duA7BUVye7X9szy5g5LvgxKqQRjU5jLNtbfoX+nU0PAXT
         aPLd0f4Xy1bPyTj35adS46L4E3E9kepSDRbLzNsu3WzJBtViR8oNYWtvhYC6RdLj8JUt
         Ed8L824TiMcvMMx927oaHVQnNSpoJe972b1ajn7+TTdNhm4MjtLmJXLpQ0EjXRpuykha
         w+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517504; x=1799122304;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pcbopZyFRN9nl+tXSD89TeYvDacCLOiGRVnpm9Qm6S8=;
        b=En+37OXUY7MYWOt3uz2sl2hZu9513cS0jugxso9F64fJREYCILYO0yucHht8RJWcde
         DnRDoxrwL6+4536CB74tJL37jdXYD/32trVppdjHf3HoA055KBro3k31o1A42dYb227K
         okmumVa5TqajC9VadassZVCC+6OvQB/7oUWOZvaXuJegorOPNJnCEQ8tSQTSRU7/hmIk
         /ZHktbfMd8aPB5E2X7pSDJBT2wWz3PJR5oN3r4kcj/eD5KmWNCfpOLEORxBJWWsA51oT
         klrMp3luAoY2IiEf4QwEKBu4j4Kvw4clf6oH7bYF5FiGsClq0sfRwQlkUy+h5C7mXd3o
         EGQQ==
X-Gm-Message-State: AB4q+uEVBZRsq/gWzByZtjgWYJu4G+lmZxJJ5LtO5EU37B+DLM23SfKW
	Wj5Tn4nEm2F+/d29dJdW+6475Dg8IkXXcMpej07G1GyUt+vaJYmFzl1gkq3B8A==
X-Gm-Gg: AZFdTZf72Yameb4iqD8YdqNHt84EG4cdjlhsN+BlPVyythUopeRuF6IPIRQ6F3B1Aaq
	nfAVB4GLUwUwvwPhPwMqYXBbfoDggGM3otGqgfr5cwQ3SXMbeY2BywS4sDLwpo0jV80VfT2KY+P
	4rLhtyoHjOahFROWVhSzLh71RuMCalrOE8Ko9k1l49YGfSZ0ItF2Gk4v7rtGiyQycu3SPQMeBTy
	7iPM0b1sYPN3NEpY/5tMPQlsUPBHtYBcwYPmMGKRNnFLqVwy2cYhUoO1Tqi0DVpJQgiW9xzcyYs
	v/xAy0fZxNIaIvNEUoZsCpS6eBmifG/vhHnDjBnmCcpULSnJWC9kQUxcCibZmo05IecPVS/j1gT
	XHjxDVWbnQFI2J6+GJcs+OFkNGUqehO2zwoHwlH1rfE+LDZyjon5iWLFVSTiahh6QQYpq+GsyvW
	u8ku4ApWSbv4HLqVKQHw59fbRw85kwKr2aulK14npLq0R/+pl+r3jbqxC5SLFaJMgsohLBiQc1f
	5QPoOqIOXOy1jedHjOD7T3juJBKb2wPQudenYT9i4tsJoIPUcEW0rE4cdb2Y5sdKgPU8nIkXviX
	qprb93k/WLEb8f9RXHjqgwFSB7LnbA==
X-Received: by 2002:ac8:5d08:0:b0:560:a922:7bd3 with SMTP id d75a77b69052e-560a9227e59mr278182851cf.24.1798517504287;
        Mon, 28 Dec 2026 20:11:44 -0800 (PST)
Received: from [172.17.0.2] ([68.154.107.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm235597401cf.23.2026.12.28.20.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:11:43 -0800 (PST)
Message-ID: <6b3332ff.5da39d67.b57d8.70c9@mx.google.com>
Date: Mon, 28 Dec 2026 20:11:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7514393219254764953=="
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
To: linux-bluetooth@vger.kernel.org, bluez@jarrah.ca
Subject: RE: Fix characteristic discovery and output on Roland BLE-MIDI keyboards
In-Reply-To: <010001a2bf7842b5-9a9f6a37-e143-426f-819c-ffd9501332bd-000000@email.amazonses.com>
References: <010001a2bf7842b5-9a9f6a37-e143-426f-819c-ffd9501332bd-000000@email.amazonses.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7514393219254764953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255772/

---Test result---

Test Summary:
CheckPatch                    PASS      1.35 seconds
GitLint                       PASS      0.91 seconds
BuildEll                      PASS      13.24 seconds
BluezMake                     PASS      176.24 seconds
MakeCheck                     PASS      12.73 seconds
MakeDistcheck                 PASS      97.24 seconds
CheckValgrind                 PASS      222.80 seconds
CheckSmatch                   WARNING   177.66 seconds
bluezmakeextell               PASS      61.33 seconds
TestFunctional                FAIL      1453.37 seconds
IncrementalBuild              PASS      196.59 seconds
ScanBuild                     PASS      601.38 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/shared/gatt-helpers.c:845:31: warning: Variable length array is used.src/shared/gatt-helpers.c:925:31: warning: Variable length array is used.src/shared/gatt-helpers.c:1588:31: warning: Variable length array is used.src/shared/gatt-helpers.c:1621:23: warning: Variable length array is used.src/shared/gatt-helpers.c:845:31: warning: Variable length array is used.src/shared/gatt-helpers.c:925:31: warning: Variable length array is used.src/shared/gatt-helpers.c:1588:31: warning: Variable length array is used.src/shared/gatt-helpers.c:1621:23: warning: Variable length array is used.src/shared/gatt-helpers.c:845:31: warning: Variable length array is used.src/shared/gatt-helpers.c:925:31: warning: Variable length array is used.src/shared/gatt-helpers.c:1588:31: warning: Variable length array is used.src/shared/gatt-helpers.c:1621:23: warning: Variable length array is used.
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3111

---
Regards,
Linux Bluetooth


--===============7514393219254764953==--
