Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291464;
	b=lO4Js+RrwLEb3GkfUSekCPjYQ9Rr9goQ/HMl8zN0ZIXMVqpx6rgohzAPDco1oFxYoJlW
	 LhvUXNhkyEPhdh44SXN7v0I7n0BgOods73U+Uof07Wp9wOtHcXi+a1p1LeOzAyiVLcJyS
	 Bq3AVVFh5OIZ7swR6BRjPRiArbLOFmpm+K5PV5mv7COXluxEGnwdIQL6CUiT+K3YobJ+V
	 AJwf/zEIEC3wvORn1DNHZOPe7nx7towE0Z6Ed7P24bLsrnso0KPifTriT7F0bDP04Scnz
	 r50nLPNmp/6HgaLCIJyBezzJCmDzEG+grldwhkhF8WiPJcW3owlrYP8alkEC73Fz7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=x0T3LFfQ7WnDXSLpBHvT9f1ZmuI8vK/10ekvf35vP/s=;
	b=0dkKCZ34TeOcGWzkc4St66EYtIHheeWYkTHhb38Er7ao65bnwAi08M95imtPdg7P0rJR
	 CyEb/qkBo3LQ0Z3V/btH8dqBxhMEltJV23dYZ2PxvvyR+2idmBsaXRT/M2Xw4Z6ugDiZV
	 KrzepvJCmLxcu8trc+wxUCTcEiKrpGMeBZaApinm/sZlm56JPik5+yLNoP0x6F50+FfjF
	 dlY8hTzoZWghhWj/YUazk1Se94q+cm6AwTf8WeYmtTMhdTgoWZVNmoC1UYMw4As7EJLd3
	 t/f1EDKb9a5UInesxypmsOb8n5xZRvy/xebuw0JxxGHv6bNYb1AGRiWRZrLuP/X5ndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZX69H/xw";
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF648606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 13:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF648606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX69H/xw
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e717f7c9fso43959311cf.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 05:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291463; x=1798896263; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x0T3LFfQ7WnDXSLpBHvT9f1ZmuI8vK/10ekvf35vP/s=;
        b=ZX69H/xw/23v7wgrDXrJCC1x1Jl1cZe64ejKwVdg145XnqdBdRDcE1tRbdpSuHZ62q
         yp0ZP6qB+3DTDaqtPg2H47RuC8aNXsntPlJk4x5bmH1xNjqLalio3DwSoiHdSBNKig4h
         I4VoMEdLkdMKQTS4Y9NRcOL0xHFJC8OuNsevQAEL4XNpUI3xgI7UXRBc29XPqby2WDEY
         TEAGTkH7B4feh59tz/PZiAuEFL5S7eHOSk6fnCL+oPUua+gT1n90+2u8MIRDqK3CXCuF
         BeRpHMBWNCY0oi6aDdabVKGJpGEAlF/4e2fAITHXOasLsva8X5RGW+2YXXjYuJ4zgdYU
         mPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291463; x=1798896263;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x0T3LFfQ7WnDXSLpBHvT9f1ZmuI8vK/10ekvf35vP/s=;
        b=z6BY0fqf7+gT4GnDlWuGWZ78McfwRGL1vQIzZjHSmauT4iwNIct8IetzBDS0/O1nzV
         XycOgc51u3i8c7+UaG/b0Fr9u8TF+LimmWBkddt2qoeOmGX85fV+IUh+p9RdIYxxEQ0m
         eWk0OuZAFJFqyF+ib79EeSl8IaD1/sNWZGmVFB9OqMinhfkjw3QXiCzmXSNgDqDbgn40
         IQOhPTqzxpaIfpbUqrXfBDSEGmyLE8VW63hv8ZQZ+TmJfYmvUFvoWdB1EtmgMRm2MyIT
         iyRN0nyLWFxrUWZFC9Lp+s6WJj4SJ1FNQn7J2/YhrW73OS86528PQf5Ocqg3pNXM5/Zk
         tf2A==
X-Gm-Message-State: AB4q+uGwcHKYA9zbbYP7dDc0meWKmBMstkV4rAau+spUNwfPXwtBzODV
	zbSHktoLRBCGvDkS/F5y/x7JyfcyB8eygK6UzgJnmdQZNTsD50d1bTWhTRhEug==
X-Gm-Gg: AZFdTZfyLlSg8bG6asljUNmWNeZOW62Ixoc2G7nEcvgZVtDyvzzwOCxPr3RmmlGcLBM
	OuP7AaWLrqgbCW7M6KyAKCBkaShsadL3Dl6sB279yZOFTt+F72mtUcg4rvOyGQgXMsRDEXmtoZa
	Bysuic9JrgbTOjabcXVxCODkAmTR12yfD1/8BkXWpXiE1zrg6gLrAFbKLAM02r8SGHoSLAsNSb2
	0WBj4Zy7+tq0F61J2jpUHXfWAaFnZlPT6vRHe/kfW+nr6JHFNAWKZzJhcRWLCJ6TY5Xjs2EjgPh
	v9VD2AHDmRXmZKo/BYbUskJi0G9ZVeTmnRd5rFCH3lGT1zEW0ACHEqVgNeZY7E43uaX+owXvR3I
	bHwxD1MD99ElDUqlounvu3/a66vb5gjbJday41OPqFLIs71RsfUAoATiLt02lA7OAdrVFYVBIhE
	tYU2x3kRoXCAqJkPW1TP7qWmd6lgeaZa+j5+Rq6d1e1mNx81VUXV+Dp3eK03nyOVLD3Yu108xfz
	08UxdEnsmHCmE8/IXCeNE4aDYJSgulg41T1d14+tFQ4y3UFhacZ3T8clMPPnmrcMxO7Ixvo160z
	gaxDihU2flbpBu36gcxuG4xZ6PJviThfYTnX38ZltAJo3pqtqAzjmA==
X-Received: by 2002:a05:622a:8d0e:b0:533:8f29:e5fd with SMTP id d75a77b69052e-5608f4b37damr188279141cf.18.1798291462714;
        Sat, 26 Dec 2026 05:24:22 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-119.compute-1.amazonaws.com. [3.41.210.119])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm140189366d6.12.2026.12.26.05.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:24:22 -0800 (PST)
Message-ID: <6b2fc006.0fe70099.2afbae.160d@mx.google.com>
Date: Sat, 26 Dec 2026 05:24:22 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9058775725428300614=="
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
To: linux-bluetooth@vger.kernel.org, danish@medios.digiscrypt.com
Subject: RE: shared/bass: Fix leak on truncated Metadata
In-Reply-To: <CAC-O7y60nGUrZYxtbcMsou21K-XCegAW5s7C0Wt7GZVL2_p1uw@mail.gmail.com>
References: <CAC-O7y60nGUrZYxtbcMsou21K-XCegAW5s7C0Wt7GZVL2_p1uw@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9058775725428300614==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: corrupt patch at line 12
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============9058775725428300614==--
