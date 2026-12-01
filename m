Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108093;
	b=qoVUaK1MUCSSXf278jkap10lkm+C9r4uUnwhd93I5ZfACNFO6CQR/O4SkaA+5WjjgpKm
	 g0iv2FaINK0MAbRJYl5yhjt6QDHsDFHEgdrkYJy99Wk3v+976+HxHoiz91FuYE5BGjjV/
	 kXl7l3ba97isxKfCbPEwy/d5I4V/E3E+KnzpiZ6UFSQUqri9Cy7a3TJCIhfjBaT1Bk9g8
	 TcK5Yn5H4d5OSS8VJRwKLk37NvZ9dk29arFDrYNbFWiJniB738Gi8BfIqi0gBlpi1RMQt
	 BnYLF/yKC0KwdrfwgXAArOjucvjT4ECa5eUx17N5b3useUf+Rhdmsf36daxApDDwL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hkIm8cw9n5+MwDytV9d2hi/Cg7W1/zqM2aPjWEybI9c=;
	b=QJa/Kc0F6kw2pQZ0Dsf7lUZfiwcRhWfhskenDkLRvZ7//wnoW2eTl3WBDOEaaDYGoTDO
	 f9P4vCo3YQ4mEeWHWF8M+l4amon6ijcNPa8qV22K5IY+QLvbHf4bAqZH/3RJ6sCG5whDV
	 aNcudDBUX2PpB3Q7q9ovDlknlQ2E5MdXnXehUkmIAANPECdDs2JswMU1nxUC4+fmzRuKI
	 EieFo8xjnm5DmnOvkl4zNVwOiCgXyyBGm0ay+v0MvDjAOcublIXL5LpWtOyMQl7Ngl/Ii
	 rvH/VvGKiOelI/Ff4R/Mk4/IcnsmaVrMEIbSf9qc01zvhfuT2VFmPjwRW+CUfedP/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FCPpk/3e";
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55157606A692
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 06:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55157606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCPpk/3e
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92123f02faeso121692706d6.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 22:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108089; x=1796712889; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hkIm8cw9n5+MwDytV9d2hi/Cg7W1/zqM2aPjWEybI9c=;
        b=FCPpk/3en7FGNskETop80+TRVjlgVfV/3RS+WnLZku45VrPYMLhXDIXZrkSLB6nJk0
         FfVF/OH2yDmOlteepDjwOwF3EAWep5oqv4CJxMm0Nra4NfSbsN4AKwCthMdrWDXk4Y4N
         oRB8WcPj4Ry0r7S6UR4DV9lTvaBOZFZ8V605sJ5F1AHnTKgA5IgjFGAM14CG3bby0CMO
         Nrj9CEZzxPL3ZcPd5NxBPeuQNQWxVa+qq2GVljoNlfvtBXy1FoixW1mBUlYn4JcgN3hc
         zhzOAp4pJjnbW/WUJ5dFk4OElI+bV/1BivHe4d9SnwlVT65JQuaABmFneht8chXhZdFx
         rP8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108089; x=1796712889;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hkIm8cw9n5+MwDytV9d2hi/Cg7W1/zqM2aPjWEybI9c=;
        b=bDw6WM/RWsORaXZEVTwt46063o5hLXGwh/orreW6C4St+oG3h2kn8WEZEGCHwnPCA7
         8Sh0EwAXT/2dZpk7DvEQzWQZhF/xxy6IKS7CC/XxGTAb9uwx/sf29ckR3zswNC7nGyuH
         czK3Y9wAv/07QZKnDevNvODyEe0ZvqV9wMQ9xdGpFLPf+dBOxlmpfowtkwb6CzvS2y+j
         uyO7B++pzsAhyXkf6JUtOUJK4WdHs90wjL3Eh96G61k9X8whHC/WQp9KsXeiMQajpAuq
         95HG02ryDn4S1lzI9FcbHoyE8gOtcVLd+hfMu++mkbw7FJFpIdz0MVTyVF7LFGz9q2Jw
         3BSw==
X-Gm-Message-State: APuU4Z9lwdLPhitAN5qjPeKXKUJkye3jFAbZaQ4MmRrgk2oYr+bAjP4e
	13vo4ZpDApNeqPEwEMDgsTm6inoAonPPZ/v1Ie3aXvDCq+yVt6rtpe+LtfBKiw==
X-Gm-Gg: AZFdTZeNUh8eI0l3QL3R1B0WwIa/4KFJOH71lLGAj420xEp2cnGk5F250JYQN4H76R+
	JqPLKOfkifXGG2UFWZtgrqEFi6hbVniRHIqSn1gS6sdK+16W6m3KPLTmRPvoyNAdKpfDHkvfwXf
	eVIbmQRejDFFNBYm5SSuMcWh+5tcco4n1kpmvcFBuo6rfmjKCUeUjCfrnI8jruVPGea1ipG+KCE
	kgmCysX1OHHYFtQ+IwOBR9jp7taNVHY3O5wE7WHY8lnEr3YrC4dvGLgKVi7MdPNsMRb9B5DKTTk
	L71rk8G6fT1uvMliFB0vw7vQpQRkNLDXlDH76B1mWYpE3+/wvC2h0qLRl3bnvsCEOffdEgt0NG0
	ZlvIy/j3EfeNkx+2LlcIDERE3MRUXmFMJYaslpnsi+PoXiQkl5BzhF17d+BUrGO1iF85YVEEOM9
	+hbHzdKA9xpgUn2Pfxw3QaxCTxR9gbmbRWy4WhbHD+4/Biu4Kr7xly7i9Jsn8wyaJBe/nDdiX4R
	8ocxVf86FdefLTCWFWKBiVm2Wq2YfamCvFAvfPDm6CeDyyWSDJDh3QCWz7+P4GM
X-Received: by 2002:a05:6214:b67:b0:921:848f:58dd with SMTP id 6a1803df08f44-921848f5e38mr358920506d6.32.1796108089327;
        Mon, 30 Nov 2026 22:54:49 -0800 (PST)
Received: from [172.17.0.2] ([172.210.143.59])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm317469866d6.23.2026.11.30.22.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:54:48 -0800 (PST)
Message-ID: <6b0e6f38.d68aaf10.107d21.985a@mx.google.com>
Date: Mon, 30 Nov 2026 22:54:48 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7280933539837572875=="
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
Subject: RE: [v16,1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
In-Reply-To: <20261201022855.1483888-1-cochcoder@proton.me>
References: <20261201022855.1483888-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7280933539837572875==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227512/

---Test result---

Test Summary:
CheckPatch                    PASS      0.66 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      24.36 seconds
CheckAllWarning               PASS      27.92 seconds
CheckSparse                   PASS      29.68 seconds
BuildKernel32                 PASS      24.02 seconds
CheckKernelLLVM               PASS      24.61 seconds
TestRunnerSetup               PASS      574.30 seconds
TestRunner_l2cap-tester       PASS      15.37 seconds
IncrementalBuild              PASS      22.81 seconds



https://github.com/bluez/bluetooth-next/pull/1264

---
Regards,
Linux Bluetooth


--===============7280933539837572875==--
