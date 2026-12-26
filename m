Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265807;
	b=5AdleVHN08IrC3IGy0tf/yRfvDgBjVxW+xfaIiqKKb+McqnZFgSMWNdATHUgtUIfML+Y
	 0YkqyhVadEJBwfVTL74tdbZNadKb1v9lBdJyeGlA9i6ky1zUP2U9O20CSGyes1O44FFjz
	 +QJDHtb6eiFFpv47zvyx/bS1tD/dowfvGiI6p70HSbA+goXoqz68WGfq/VJqZcaIzZOeC
	 nqZpk6w7dQg7Ip5N46kcw8OOwmd+sw4QLS9urqzdGY1jOMVnj4SHMXfuJGw1i5W8zz263
	 R712psAaMxtfjpb0o+7VzZpVSOgEgrcSFrFUYNiMlIIx5HDxQLVJ1UGNtm/AeMrrGtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=5Y+i3uxHxyuIioHUkV+5po9NMz7vKV5nPJFwyXdFkPg=;
	b=nID7dF5r1MvUAGtM0RLUWOKWCBjXvybolC04cTYmVmez+2LIQZxiL1PJ9f4LtdA+nTrT
	 J4qG85XwnLA6tuc4rvsDozAkwnIiGMD+qtfsTv3Vdd0OUSCuS6KHCZPsAvIF1MNcNBFTS
	 FFTermHAX1qrZriVeAIzHM8aITFREVFnbDSefZVGUyblfbfCp398yrQSTk7RLMw53wF16
	 Nyvbuhfwj1mJQD6Gzpn27Gi9UMRrFVsXhSE5RMrle83IuCcUOB3DrcmbcSJc+VWtw7OSw
	 NHM4Ljsu17iH9Nu07QGOKL68ILQL++S9Fq5nwLHV2BwvTuGYEbkL006ltKQKw5QEAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi2+xpxt;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9666B606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 06:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9666B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pi2+xpxt
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1442584a91.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 22:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265806; x=1798870606; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5Y+i3uxHxyuIioHUkV+5po9NMz7vKV5nPJFwyXdFkPg=;
        b=Pi2+xpxtIkPM7Ctx4ZOn5Fhrget73y9soul09Y8ZXPHshw9H36c8B0Y6kkqiysSsyo
         TwzzUxH5cqSF/TAHJPIPOm2pJRl9FxLR21KSAUI20qHWRrPHorVJrGZzVasTFNzMqX0c
         JPfRPT/Br3fxArkzdGSwL+nWcjhq7tLfSNWKoiajvqhwVsuG8g58ffgJgDLjLAC/lXU+
         Krp2PuD879klHT75q9WXrBis1ovWATV8nibjvUfVhY5JNXpf6ZwXrmTu8UMRXspbmSVu
         yuP3+WbMBgrAglvDcKD+uNGrajtnoxP3Ab0/afoiORA7N82YvrKBqxrPwKQPGNL8mYjk
         GULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265806; x=1798870606;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Y+i3uxHxyuIioHUkV+5po9NMz7vKV5nPJFwyXdFkPg=;
        b=Irz7Gb/LRb7pw1A1ynLuGM4LLuUxzNxJLlzB93jBjgSgZ26Qwp/n0CFGe5s7P63LQG
         L7siLY3Hr6/h0EHm8HTFUGRFZxSHEJNGvW1h74yguQe5m74XhC83J4mr8X2ykWHH8lm7
         gbTbjCZBrKDJmxx4nVCaZgZASkhoOlxE0w+cwja6ed9W3yhYVLZe/rdwzhlLIOu3MPw2
         TEzQbck9SLKl6jmYpxA4RcSJpFPEE6Xcl3x2AX18Spe73bxhZpeiSxmzRJzJrb+SvRIw
         bNF9cjpztuMUPYyeytqF/aXs+1/2uBB7u0RFeuLdbXnOmtKrVmCSOScYAqNJp6OfRfAa
         oKCQ==
X-Gm-Message-State: AB4q+uEz9P3C2t9SI54KotvXPGzg+Y0fNgPl0mFVAxu+zWb8JZAgAySL
	xBqUJyoKXU2+sxQyHA/1mjeQfsx9OEYhOuZX5Nj988yyWev8SiyQw+9Tbss31A==
X-Gm-Gg: AZFdTZfuemzP7ZN8GmXndLkCBmMvQ7kRQtJo1fUGwWzueMfF1OWmL8lgkLXSokmyto5
	RH27OrhpDpWwMBf4bvB6QejaNi/mnSNOw5UH2fqfAEly81F0pfHpRnCOBObB7qkcDD/x9DS203n
	KOmKPtvT36+CVtloWAVjDrSQ5a0x5QvcJA1/IUnv33dewldEMJns9x/h8VTFA4DbaMTf5Yc4LGh
	YhoUbhay5xKUNyAk3K35w5X0ejqR+lUzeK7Ineh/8WxBWBGJJmyAwCrC40TtgYKthDtIWGP85JB
	PMsvh8GjSjg7O9uH/yD7paWnP3ADO+VDlVexv1q2lBSXEnIVbcaS79w+Jgg17NOBZdIxS1egD7u
	QmXVpKdyweQ6ceCQ/Z/gOjAQkJBmiAGU365eREV9A2gkv+HeBc1wAk39cm15ZQgX7TSQ4ODuvpa
	qh6oDM/LO0REFCXm+QFpguqqVr83FxC3GEeBBnbY1qz4h+xRaGWdeo/szhrsiTaXhMHucxjH23o
	4y9a7v0vLbfjzTlbNuwinnG7IF3k/WWhvE8qiLBNo/zKbgW2w4O7ofRLiLjKy3DRtsRQLszJSNB
	bRqdRVyUa2Qav8JmLCkmWEIeM1/yA02NHq8AP3JJXn14asT2Jbyth6hzHeVNog==
X-Received: by 2002:a17:90a:d650:b0:3bc:1b14:2ab7 with SMTP id 98e67ed59e1d1-3bc1b142d1amr4929759a91.39.1798265805986;
        Fri, 25 Dec 2026 22:16:45 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-136.us-west-2.compute.amazonaws.com. [3.42.157.136])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm22479662a91.8.2026.12.25.22.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:16:45 -0800 (PST)
Message-ID: <6b2f5bcd.ef12e8ba.1ec49.11e5@mx.google.com>
Date: Fri, 25 Dec 2026 22:16:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4051620872581665792=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: [bluez,v2] tools/test-runner: Add optional log path to -d for QEMU
In-Reply-To: <20261210-tr_vs-v2-1-c2d46a07d29d@oss.qualcomm.com>
References: <20261210-tr_vs-v2-1-c2d46a07d29d@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4051620872581665792==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [bluez,v2] tools/test-runner: Add optional log path to -d for QEMU
   Pull Request: https://github.com/bluez/bluez/pull/3018
   Created:      2026-12-11 01:17:21+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4051620872581665792==--
