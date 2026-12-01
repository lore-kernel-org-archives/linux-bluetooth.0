Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107833;
	b=QE3q5/MlshJaGx/qkiSEPtttv/CnPNGMHFHK4sbiCjzOHkltV1OfsmL5Wz+P4gaV1oWR
	 dSzXZ8klX/R3K4ZnsjQisahCNylyH06IDxW89OY4hIMO6VEUE5GJ9x47Wr5DhAEZwMza3
	 gsa4/xwQg0pN5edRz1YVootu9lqZRHo80chfQjASjY1QufWSwXlKVag6+j/xFlbXz9L+a
	 lc6ZQ6OGRAlrFsSfN4FkrS5Jy77nm2XGW5dPngvcCpVgaWklp8eFiX05AkM7E3WJloHpJ
	 2bQquZ074K7a+lxabUBloTHIIsiZsmuDG/d7fCDZb8yIUhNkY4svsiVyK3hcfe6CAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=A51dEA0//UxmAwUIW3QldvNosoTmUU+S/JLZuSNxlto=;
	b=0Gri9sLGJAW0h5H/pV8ZuvPttqGqR5JRi2lxhxGhLw5fEZsgx1jhSuiamUdL7n+Lkyj1
	 Jkly6Rr8U9uTYX1J/9EHhmHnRG6TqNCrZC4Je87ayT5Gan06mtDog0uZq6KqBOpsDEBXM
	 FGIW2Ls/hgAPhyGCU/xHeyJfTdOUMpP1WPKkrpAUlS+dqgRX4oGNX1vpaQMGPsqOvNm/f
	 K+P4yRSUfPw/TEkvNMf1UaadxdSO3PLr/R6PxxG2aUDQRD1vJ9xGNEp5PIGOx+gOTTzOM
	 TwZ6GhiU+2q+AXe6tsvo1/mYICxukjJLMQM4+rSat7owq0/jHSROrmr9IqitBCU0KAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF1THlV4;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BC8606A684
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 06:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BC8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF1THlV4
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71b30ed75a1so6443617eaf.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 22:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107831; x=1796712631; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A51dEA0//UxmAwUIW3QldvNosoTmUU+S/JLZuSNxlto=;
        b=cF1THlV48woenqqxhhgJ3plmujTSv/TijRYPlWBXbl6iQuQXRF4f2ZufVgEpqAe7Qn
         O6pr6lSI5tCtPS8GdH2bbrdXC3heNrl2wI+pOi22NTRs02NpwfVMY2qQ9mG+ds2TB7qN
         VqE51qgNRJpR4F9QEc16Yi2fU7RnakvWGN00Ut/LWDIPRUhq5uc4JTzx02MSavNCwl+u
         CPRsIhADnwTudtuOoLLoCA82mn6CcIuXc3f1RZ67P3j7FGnPsEi3rNumqLiSYwMmUbMc
         X9VGCS9uOirjZPqsO7ZkbMKkBAk6vAXsGGsH6oewgsKja1VSdV14mooyo5QuH1Z0Dnd+
         Jurw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107831; x=1796712631;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A51dEA0//UxmAwUIW3QldvNosoTmUU+S/JLZuSNxlto=;
        b=wEEEFcIdNtQgIvpy6vbbx7UWFqPeywGdybWJeeaPqaHGfRT/NXthD1VoMu19tdOCW+
         FhafDF2jbEASK+MdTDiqvJDECNh252OhbdfBBxwTwkjtIrB0ZQuu9VXvA/Oh8Df/GDix
         kI5+8GAHpaFFdKs1TLtmig56o+XBMushBZ99s250uRGdUV9V+s/4McLF7lHDbEtCfdHo
         Iy9LEoGr/zR4SZPJMwAPV2wNXs5Si82QZDEbmMkgImkbkzDaE2o20PvUdtoKIeSyOMEO
         7H6+E5DaRrhuHzVPvkm5RZQtlmwhFZnHtzz2x/lKMf+0R0NuV5qjzOUPzn63TVFUJahE
         SMyw==
X-Gm-Message-State: APuU4Z+QLhG5UPc1haPqcHZIMFLVlsoUkDrEjy9qb2HnLUbh2ZQraOJ8
	WCCrOjobs/BIqUvH5DRn8RvfNleS5CFtnXHzB8fMwOPRvYZQUUxobhIpdP9i+A==
X-Gm-Gg: AZFdTZeUXnZjjeBUivPkohiZVFcPSorxuOd/M0vRCFE7EcgHkVxNyMqBbrLxlW+3qYC
	LHKUIHi+SFh0xnsAGWz3rA/RjGmSAWHcaG+J4ckjxCOmp74MBpH4kRK587023iGPQEzc7FCVv0R
	6QUwPA1m4IFwPR2+O08s1LmbyUL1EpikyDVkKQWD/9bc2f909wY09LhJDmoXPhVzrbwm01BsA92
	4HwPMV9PV9YlwGCNxh0vr9F8KD6jt/vBOOZhZaoJ64MnWvXsiUpp5hHExGhGsChXAHyLIXhM+yb
	o8qkgfJ2mtskNtyqvsk00TtCFYbm5JPoRRtZBkE6v3gotxwj8PAiIaRj1V97+r1/lndRkbtCOMU
	4VQ+kDXIghC0FUkTWumytwHdo2kcimKVjKU5CB3HJ9g4Ss2giccshHmixXFw3RAWXhveX2/3uXP
	R+DF1Fic5Ffibt1U1gt1DTNg8nthnkqyf6SXF5LIU0FzDQn4IPXumLffRntfvEe586uo/0gAHO5
	iHT+Zr1oeX60fYQhN2pivdw+Jql6Ft6DsX/WarCo09N391PH0CySYg4vSiCbQ/z
X-Received: by 2002:a05:6820:807:b0:71a:f0a6:e2d0 with SMTP id 006d021491bc7-71b3945c227mr32956398eaf.34.1796107830915;
        Mon, 30 Nov 2026 22:50:30 -0800 (PST)
Received: from [172.17.0.2] ([52.242.219.182])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380e4a6dsm25620155eaf.13.2026.11.30.22.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:50:30 -0800 (PST)
Message-ID: <6b0e6e36.a9e78534.bcbf.b3d5@mx.google.com>
Date: Mon, 30 Nov 2026 22:50:30 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3795559361341549517=="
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
To: linux-bluetooth@vger.kernel.org, chandrashekar.devegowda@intel.com
Subject: RE: [v4] Bluetooth: btintel_pcie: Add support for paging over DRAM
In-Reply-To: <20261201055239.3518180-1-chandrashekar.devegowda@intel.com>
References: <20261201055239.3518180-1-chandrashekar.devegowda@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3795559361341549517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227649/

---Test result---

Test Summary:
CheckPatch                    PASS      0.74 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      19.63 seconds
CheckAllWarning               PASS      23.31 seconds
CheckSparse                   PASS      25.03 seconds
BuildKernel32                 PASS      20.64 seconds
CheckKernelLLVM               PASS      21.32 seconds
TestRunnerSetup               PASS      456.82 seconds
IncrementalBuild              PASS      18.48 seconds



https://github.com/bluez/bluetooth-next/pull/1265

---
Regards,
Linux Bluetooth


--===============3795559361341549517==--
