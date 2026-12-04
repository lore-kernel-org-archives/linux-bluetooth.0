Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393958;
	b=sDfrS6LYTtHlf5q9+rPg+WqSGlrBBhjcQQCOV+F6B2Sd5o0pdhfw3MWtImU22zqD1gQb
	 ONDvZLKhr13/Aeaxrg0RYaoMWyDxJAIsDKke7rS/PKDHDabiinJGWUMk85ZFkAQMgylCt
	 lRtW6clVF9GJe2BHUWQjtGI2ebrjify4T4uB9ntgh5KPyhz4vosAOtikRzTULQy9VqH1P
	 2dxlFV90hxSHaxj1vv8vj7WCfjUhkfcZO1dxBBpTsBMuzVBYDR+TqL+JT9CmksDlVRmVM
	 ifQOOocepmJ8tYJULXdiZWCWDZsXi2+cZdILB8rlAJnuhWzjNk082Ht7OWtiA7KtgVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6jkRyhcXC0yPOopcaw/FL29+hZKeztt+iKidQkHh1xQ=;
	b=Y06fC+m/wuzsa5u+ceDpxkXisya4lPjCFiLt/kPn9yAV0Z+7oqbSsD9x/SSgDCWHcSha
	 bz11bJoZ3A04Fdqdhm+ObITa4uXgPvjYSyKegb7FVQWv8sJCYzXZgweSA/g8lp23JorUj
	 5EGPNcQ/ZW+opChTAi7KZJydgYggS/W9dVMeBVhnuI1C84VHcAcIzwaWjoDusT+twR1CX
	 2Ce0ssHnZMqz8zEYl1ej/nCpQghZYA9P5keyQq8lljkMd6BLSQX5Pee8KiBFuKNpV2zWn
	 VkOQT9/ktZHmEmfQxqs/E2xagDwvH0ie5QotizN1K2dUanIbjpmXkiFF6JER8VDeEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSJuGcnf;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A0A606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 14:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSJuGcnf
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b3938d98so523350a34.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 06:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393957; x=1796998757; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6jkRyhcXC0yPOopcaw/FL29+hZKeztt+iKidQkHh1xQ=;
        b=iSJuGcnfqBQj6mRWEGxr8q4IjbB9UJy+kcLYj0/ahqMlv0/KqYqqtCelLlV+JAwg1L
         CMNysH4GfyL0kKUidNGlMhZOPfmf4Y9k1pVn+WmytXWzyC6PCbLAo6hG3k6WAGfE4HV5
         FdJLeE3u8ovzS4DDSx/ne26iaJzhWedRqeLitJVlKFKJcLUlcDwMzj2m2xGVSfz2wppl
         2KTsHaB0yatM589VOSg0z5GGzMEOaSMIGBQJQpZ6R6DJNsOr0iStt5ONH4Tc02dkesZC
         w2eo7MKoJRUB4hEsErBJ4zZKX0CkiHcdY8ADDtZACrlAmLa9fNgQlz/XwxKt6qkGCVxi
         wrzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393957; x=1796998757;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6jkRyhcXC0yPOopcaw/FL29+hZKeztt+iKidQkHh1xQ=;
        b=YFazZVKAgnawM4ZWuYJCa53UGM25xCkWl59DPmpWGvTnHCksiQhvnqyH2CY1Z0XxHx
         KHrPDj/0aXx69A17powu89t87VFh1nV9XZr+BUz7poQ1HK8So9BPBIIZdEfI7KKU3F78
         pCAOdUpbvk8yRqRfcnWT/LE5TsiB7tQOP28rEHCZZewE7gEyxwHF4ia2eINteivrw4OX
         94g2jT2n9FmK/lZxmCQJtYSCOQMglbPedyFpPcoafdlnmLh2PszMl60X3+L8JEt5Wzx1
         zf7px/mEV81kXt6JdMFDkFGWS3M2FhuRa+H+DztQtCkWE3hXT3E4pvLuOSdVxS+RJhoN
         pUNA==
X-Gm-Message-State: APuU4Z8bbnjaSP/r+H17NT3rBlxOw6p/6vXmpTxbhPNxqLkgfAHne/Kk
	DdlTzSkD+aYsBOvJibe7fRj1ODQOnEDBG2Gkr3oWj/rfEp4ui5WmSsB3B/THNg==
X-Gm-Gg: AZFdTZetHWj3nWFA+/DhQOeofqJE+wVB3kd//U+oJGVuJG82mfk3OBRjJ1HAZxTmPjm
	lYeA60t4jX24ouSLnf9IlwWLbXCceX5rmn7SzWNbpjqOj0znR4v8ZhEHYJoSHBmt2SDepNypBmD
	Q8RQF3Br8Ot1jWH52GEHSEloVzfGi5zporyFByi2JwHScMPE/xcrSMAuv2hQCxKu9YaBpGpLBbT
	dhxAxZKQAnTUzey2011J5BbtZMb/hf6Vg6VX317xeEAgs2zfgWF9EPotD4LIe8PjCaZL5NF5F+Q
	Lh1bMhg+vzBYqVCt+0dzSNBiWMgchhlKFxAK1pwJIweEYQdGqbfPoSuakyW/FNzVymOEOBwDjvA
	uK6bByb0PWivB4IaM18AL2i4ocJtQRL6KbNWLpJy/a5oTQfF+u33i2VTS6+75cSenTI0koUzKF4
	9thYMl+DraqYAeAqJWLFCKMBnqIA/gaUJtZtrkZl1fNbF+Gc4hZaNZVOCHjxoeZRFIOEjkUJCmj
	sHZIrbyq6AMHhIc63/G8/ZEI0z77U/nvuOtLwMbSZPkwluUQqS7gQ9wwp7gJdy4
X-Received: by 2002:a05:6830:4388:b0:862:a0ce:f557 with SMTP id 46e09a7af769-863f8914f29mr2291865a34.4.1796393957271;
        Fri, 04 Dec 2026 06:19:17 -0800 (PST)
Received: from [172.17.0.2] ([172.169.239.54])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8350fc2sm2190698a34.24.2026.12.04.06.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:19:16 -0800 (PST)
Message-ID: <6b12cbe4.f1ac4292.1cb536.ef75@mx.google.com>
Date: Fri, 04 Dec 2026 06:19:16 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3405385367891992417=="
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
To: linux-bluetooth@vger.kernel.org, ajay.k.v@intel.com
Subject: RE: [v1] Bluetooth: btintel_pcie: Rename yoyo enable flag to ENABLE_YOYO
In-Reply-To: <20261204065921.108324-1-ajay.k.v@intel.com>
References: <20261204065921.108324-1-ajay.k.v@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3405385367891992417==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231595/

---Test result---

Test Summary:
CheckPatch                    PASS      0.82 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.26 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.73 seconds
CheckAllWarning               PASS      23.38 seconds
CheckSparse                   PASS      24.43 seconds
BuildKernel32                 PASS      20.47 seconds
CheckKernelLLVM               PASS      20.25 seconds
TestRunnerSetup               PASS      480.62 seconds
IncrementalBuild              PASS      20.00 seconds



https://github.com/bluez/bluetooth-next/pull/1287

---
Regards,
Linux Bluetooth


--===============3405385367891992417==--
