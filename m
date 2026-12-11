Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007173;
	b=DLm77Jcax8bUz/353/3G7G9HWc1Jum9aPjo+W510zlu17i4jd6IJ8I/6sQeqplbS5o1U
	 YLCCxqfRHkukqHn6XIXTTHuah+ZklM1W9InqGzrUBBaCrv2nPHK8NLOYwVpUbK8UzV6tV
	 7otjxG92iwmV8nmCZotn2dNF14pQ3UZmQ0BL3KAN6ppQS/i9fFAPAdUt4S19HyGn9+q0l
	 YGyfNmBjbMryWHgduf4z9G7HkDRPRa6yBjjkpWJaVDVZ6fUjn1/6mVHuwElyrP2xJWMRp
	 PgaYIr/ub48cZv+cHjUU+U0PZnBgopKSJlomiNC13Gya4l1D4kGDajpz6OaYzJ164jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=52dGww6XkGLxP0nBpQsKeklpLv17YUrUmm0j+G2go0M=;
	b=vqw4M8Lqc21j6d7CyetrgyCWLyK4ic7NNQfLTqVyfUvmL6s+DLsCFGEfviQ68UdvZpVz
	 82Xg5VgBLnlgVnHHXQECM0sohsI8R3DvHo6/npOcUagxwefblcsvOEOjwIBkQrQPLEGEK
	 la8CMLw8SOirar2SQ2m/O+pWvakBL6jDMRymCQ0Mt5X6q6lCEIo6NzCxTMbu8X5CUCgg+
	 jATfI3xxNNLN40b+Zih9Cwu+sMGe4ZZv7XILj+7PWr99dxyK93ALLVC/NIevriCvW1BDH
	 UCKmipghLVahzPLqmyDw/1S/GuUWbd2kjEnYBlefPzbz70BoDeA8Bdf6pGVYqXm+Hqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nt3809we;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583C4606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nt3809we
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dad1e3e649so438843137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007172; x=1797611972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=52dGww6XkGLxP0nBpQsKeklpLv17YUrUmm0j+G2go0M=;
        b=nt3809we70WnmBZpORI5towSu8kv411IKePlnWzwG2cSk72j3WH2x6BJ1b2FgzzScl
         kZN7rZYSxvCy5GAlfdKk5wM2YAOjF7sTdC5lVf9vM3QuOrXp09qUrVrq204340fOrzPI
         JTlyw5wbCxPagxorZ4/xBgPyVG0xQH4fwrfkJTxFXxZDke31Df2ulARZS/5ie43hA7Is
         7mbHDPvAbpbs8X5dgZ9G0+Nqu2lLXQPVME6C0HF3WJss75EfZsIc6f3PBj17VP3TRZP0
         6Cm4yGd9QI0W5H4ZibgrWsFQG4z7R3zdHDTR69ZqcIq2ocCg+Ibz+YxDpLh6rQxvKmJ+
         qE3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007172; x=1797611972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=52dGww6XkGLxP0nBpQsKeklpLv17YUrUmm0j+G2go0M=;
        b=paQ3H/HgTYz/56HjlgeCmyFoxckD5JBRSgExUr9qFXLtlbpFh+iF/AHSVtdDZJhGlb
         d4j7UVPfOMcQdqdt0mwQvkm3aGt4AZbo5ZRzGoEhekIvPSM+yXfdm0wwI/VLLQEcOmFD
         MmPUttXA2iV/ocLy1Od0v+s0HY/4uP0+VTFIjJPE8pulfltViXapcDVUcQH6FoW2tgTQ
         q8QESSCfMpg59JtcVg3qWG5RfHuTTkv1s3vLOdXIqqahpBLLmbgyo7X+PbZiCu9nTjiJ
         zxZGIN+Vxpmt1LH4s9EicE5wjbYr8tnKjbkAfSc/yab2Az4a0SbQCEhbFiH5WtO9MT1D
         H/Tw==
X-Gm-Message-State: AB4q+uEyRhbMHcLIprs8ZctbOg4ukwaJPec2Tn+YHZZGJx4QKA0EMxW7
	1kXt8Bfzcr2EpchJMhw41Ck+ptidl9Qb8cKg1Zx4NBMqWppDSGnPTXVoVyenvSw0
X-Gm-Gg: AZFdTZe7PNH9d/iF1Ayg2fUoOzUVmpLMoN1BpcILYctdVLIHpI9c9RM3b2IXgvQaGnx
	u5wzLCTgEG1f9fm9OWornQxYWnkdhmhnRw0rNwAUxmT3opEyjtecMTtcDua8oDl5uO4z5pIm7xz
	cDPHj812oBGGG7RL+5F6AkQW+NOjsHPplDsZjMoycgslgtWiooSH+t/rxmjHyl6WuRdCUMcOe8R
	ddWWja/sQ9bu8jaL6sTdgjfwPmrwx4I8y6dgfQmb/4D2ibRKlVwGmDTobYAU53yp5UherYnUbB+
	0ltxuk4YjopBFQO+0a7ySHfCoJvFi+MnCLLZ9jE4FsVYR0K9adA573MbhphlROwEFmX36h4T3oV
	x6s5b2LZefwbXJrtlTkwKl8tECPJOnshlB5AMhhi5tej+dboB+v+3D+efAMRp7RPfj+Ex7Kpq72
	Sx/B8ShUJfJdRg0mm5P+ZvAUhjGeVv1MuhCPFs/cOi26LlV4uxRdOg9+DVx9rwd6/2I8udN2AS5
	3Z/k7gMKSnyDnKd82JG5BEtaRAm84KlKNicfac2cjsQ2evq3xtQczBvuAvS0ymY4XtyxaMFpy0F
	WE8BymKohjGdQ/ZNif81QzemxnGLK0x0sdzaurceJosb4pFAu6zZGoVWSnyOREkwQb5XO7VrCsA
	DNbKwT/zsAxNOg9lLbYf22Gjgxy+fXrUrGYWu31AHJmhrCz6rmLq2s/U=
X-Received: by 2002:a05:6102:2922:b0:7a1:f980:e934 with SMTP id ada2fe7eead31-7db73112584mr2691570137.16.1797007172260;
        Fri, 11 Dec 2026 08:39:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm1288440137.10.2026.12.11.08.39.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/2] Auto-accept pairing of coordinated set members
Date: Fri, 11 Dec 2026 11:39:20 -0500
Message-ID: <20261211163922.4146035-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Once a member of a coordinated set is paired the remaining members are
connected and paired automatically. Since no Pair call is made for them,
their Just Works confirmation currently goes to the agent, which has no
knowledge of these devices.

This adds [CSIS] AutoAcceptMembers, enabled by default, to accept Just
Works pairing of devices whose RSI resolves to a set that already has a
paired member. Numeric Comparison and passkey requests still go through
the agent.

The functional tests check the central does not call the agent while
pairing a set, for both Secure Connections and legacy pairing, and that
it does with AutoAcceptMembers disabled or when another device
advertises the same RSI as a member.

v2:
 - Call the agent if another device advertises the same RSI, as it
   can't be told apart from the member
 - Don't auto-accept devices already paired, so JustWorksRepairing is
   respected
 - Check before looking up the agent, so it works without a default
   agent
 - Add test for a copied RSI

Luiz Augusto von Dentz (2):
  device: Add option to auto-accept pairing of set members
  test: functional: add BAP set pairing agent tests

 doc/functional-bap.rst      |  44 +++++++++
 src/btd.h                   |   1 +
 src/device.c                |  11 +++
 src/main.c                  |   4 +
 src/main.conf               |   8 ++
 src/set.c                   | 104 +++++++++++++++++++---
 src/set.h                   |   1 +
 test/functional/test_bap.py | 173 ++++++++++++++++++++++++++++++++----
 8 files changed, 319 insertions(+), 27 deletions(-)

-- 
2.56.1

