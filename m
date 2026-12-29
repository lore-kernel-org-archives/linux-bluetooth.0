Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569100;
	b=0zMzBFow90m6o0nanQa1Ub1MlmG5m3SOal+J1BEgzCvTbiqZ4gui5f8Blv+DFHFkkoMw
	 huIUx1RTUA8OBaeMzg+vA4nbcJfYgdODtpjD8HBHOdIfrKsFZ+utkqCRHSLMTZe1vtQYt
	 9fVudF4H2146DtrvK8An6wFqt+2u5YzLPARuIncVfypv/QwP2hyFKlwW2MnKNMCS1iK4L
	 /+fVpcK/eCC70kw+bHu/Mvj4jAEXkVLFY+hM0G+k37hZEmxwCMpJembVy38OjyzliB3gO
	 lTqiA5+cxxmmeKARdgJ3tVIaJL+ZE+zGlOogXZotMk5Cbwu2QyK0/dczwX4Dzk8t9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3QfP3i3o/yyFZXUwkBUAxb/vm2b4T70vW33O6NbIL94=;
	b=Q/CxXKsQLZutNkff49ZJLkUfuFCkjdu5tJE6eIlR5msJqXNbS/35ahDGaqgKHr+KtAsa
	 v+F6svHw5OC4RViGQpbSkx8FwBNCYlDSTh9s5cugeBV/9H54W7kLo2j3bZpnAhqbHRPQa
	 Wf6q7ieXpwUZ3s7nnQvT0yUPTyVURcIY1RPoghIcoLpXNOqJobls3Hfn3thAHCdubTyrJ
	 teu6LXp7xQeFFUkR2dX2DuaodyLb8sJ/Q7DPpvk6ehrUeffY79CEjYsg2GSEWrl3XsIvr
	 OCDwHjS9l4Hll546aI/4HAkBjKHrj1FZ9uCjbJn1XqeR5pNAzV8cxMDlPAWZ7uEBTKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FONp4+dV;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678B2606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 18:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678B2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FONp4+dV
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-953020da262so966963085a.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569099; x=1799173899; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3QfP3i3o/yyFZXUwkBUAxb/vm2b4T70vW33O6NbIL94=;
        b=FONp4+dVjBYTKp0r7gm442EAi7DtbaLmkl6vvagqKRJFPshx//DgWiwxFR8B1MAXip
         v3ecMMykx4r94N7em/plRj/AK1bktcdW8IdjJW+2HaPBjQPK1XiXGWSLvzgTXN73wMVW
         nqNg9WMj6SbHDcG7xh8n3GMgxxNJmuu/i97gA/ZJX69jY5Uo4p8tJ1eL406oUr6TZ9MG
         wKWJ8CxdkuZtpx2B+ZMc+dPB2gF5ynyLKOz9P7ej5yxdvAfs2BCbnSJ71aWhhIeUpP//
         GzmKXAyvPf3aKB0RxttfXqQvTUOSGl4l5snSIFAt6NrsG8h/kh4qEuJP5kDSZU5+iZ7D
         shYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569099; x=1799173899;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3QfP3i3o/yyFZXUwkBUAxb/vm2b4T70vW33O6NbIL94=;
        b=lQ6A1s0Sxk8irFzdkq+GNqDhM0DdzQd9FDmOZ+3+bZMIaja6uHfADcBoQZxbKBNMtX
         I1a6Oz6uERhfAUxbs9z+jOa8G2fywZ+SlpuZXHZTIuaij/1c06ZKMsBGkQcVcbPROC+b
         3orPZyoCNJ6MpTALyURJJFRAI2IZmZsF+Ifbl7tNJfqoDIQDzBQR8FJm8sLg7zKm9Uel
         RcqnSX6o6/MP54fyRfb4Pm4gF9E6G6zajDf6oRimTLsadK4QsLzkls47v+YdgqUPT8mR
         1w1EAsyP9nU9S8GlEe/XHlImemeVJ+/gwuXGDHqoOauPQBoZKzYwAnSjlF/rGa3rGGyw
         JRAw==
X-Gm-Message-State: AB4q+uF9ApVDo9vW052LFzQfKnh/6e0If2znEIqTAadF2nMqzZIxFPmE
	NVu2pb7xqqK3Ch9k83MU4LOFy35K5bN/zj8oI8OiBvqP/EZcznWm8OZo8j7dgQ==
X-Gm-Gg: AZFdTZcA2W6WHf6bTNWhYoRgqKXW0k6Hldv1cZyJtHEKMbSr69scgNO2ebR9NFmgG5f
	4ionbcTazoAbABh8WyJvpigh+yFmsjEoUltm2DJ/BSY/c7AJ2eV7aHyiGMx6fmK2U/TXUh06Mbl
	cbvFfjYDtobl4QHFelZXZPEujsTCiU+JflC3QM9CsDXcIKNHpdn4WDPbbNjtXX9UPykiupyKe4o
	9RUPxD74vp3dGM2FW7KTFFNj8CUIwRYuVNEkIjmE4yBbi5TWoVpn/JvkygueZsdEhYgjMyw40+R
	Cu+PnLL5FoDjzVhR7TEI2+sikSwaN9IOVnKMky9i/19bj85CtM4V5KR5G0lrIeIsxQT0pl02jtz
	ZGO242to5yhw1Z2Rw4BCfijGiKOHEw8+e/IoBdZQIChh0JlrIcv94b+TmjCYTGt3Az3sjoOOQ2e
	ExXl2/awk8pMIMSLBjjCN2Ir9GgV7x6sm3O8nsqLJGAgHGpmjal226z0MkCb5uXdMxD27dHamJE
	0LKeAGPNJC6k+kbB4V4r+5AU66qyqxy+uygzn59FbHJOjKOoX9wrkChOdgkWDt6dvIBT2rdWMfk
	3xojTahqekszYZ4zte9VeZWgdJyA+LQ=
X-Received: by 2002:a05:620a:1714:b0:94c:6a9b:2b08 with SMTP id af79cd13be357-9562a7bde45mr4018762085a.13.1798569099401;
        Tue, 29 Dec 2026 10:31:39 -0800 (PST)
Received: from [172.17.0.2] ([9.234.220.233])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm2313164585a.33.2026.12.29.10.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:31:39 -0800 (PST)
Message-ID: <6b33fc8b.e017199c.1f98d2.c3bf@mx.google.com>
Date: Tue, 29 Dec 2026 10:31:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1303591148443779207=="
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
To: linux-bluetooth@vger.kernel.org, aluvala.sai.teja@intel.com
Subject: RE: Bluetooth: btintel: Add FSEQ support to the Intel BT driver
In-Reply-To: <d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja@intel.com>
References: <d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1303591148443779207==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256319/

---Test result---

Test Summary:
CheckPatch                    PASS      5.25 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      2.24 seconds
SubjectPrefix                 PASS      0.87 seconds
BuildKernel                   PASS      23.63 seconds
CheckAllWarning               PASS      26.65 seconds
CheckSparse                   PASS      29.51 seconds
BuildKernel32                 PASS      23.45 seconds
CheckKernelLLVM               PASS      24.31 seconds
TestRunnerSetup               PASS      554.40 seconds
IncrementalBuild              PASS      36.07 seconds



https://github.com/bluez/bluetooth-next/pull/1472

---
Regards,
Linux Bluetooth


--===============1303591148443779207==--
