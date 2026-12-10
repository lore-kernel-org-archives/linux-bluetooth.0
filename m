Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936918;
	b=nLdn4Vuf0ok40r3AnME9LgMdTEZ5IKMAItIxxwqtQGRZdAh4m223XQ41YC1D3D/JZxM9
	 ZbezG94Sa3N5PntdSpU3wBduCNNbG08aBYuspBOU8mcKq21nSY9+wA+ftxIzNPJkhxNsi
	 +lyiycw8WHWCiFG95FsM72k0byDg2c5p7wZ9BhHngXeHQ/px1sWf4coHQw8WZTJ/qe3ky
	 ct1YQcMiDv59i0biRDIrDibaRQUJi19Mchin0TNfDvYSBE0qI0XQThusPdvdIV9gwErC1
	 /eTHhFWx6P0LR9Et/CFnHBa0VTIHL2GGNG4LSQLhHlh0ZHQ90UBrNpARe8qccXcCfpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=XSy4BFEfAtmDqX562+oYmNOjgmp2NCXdEiKBFLL9jiE=;
	b=d5OO5LoAJQm9wFsEhK8NCbjaGGBiuJau2wyU/cGPTy/6Dp5dUqtbn4m+Ldxg5Ejs4w6M
	 ydDY49CG3vF2R66u3BL1KnJo53nXQF2imGMuP4rSamziYxCfmEnnrTxIqzfCEBHILWC09
	 cgQj0KUqS2O/tLuPzDnTlIbIql+mtXrTGaLwmcbORom2vm0jomb/bSJ1Qur2/rdWbV0tf
	 8VLmVx+ZYWYGbK2PmHEEFt4f5mwfXCdp4R087DrrsLqrjzY1wlnU0ioRHwmRWBAvRUZp8
	 ZGvtc4CYbRlTfTRTVllJqyybZw4Whufj8VDgWg/785gxGag5HH+psATtmkxhzNG/Nyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxgWLyw7;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114E7606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxgWLyw7
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921e1922e92so2801496d6.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936917; x=1797541717; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XSy4BFEfAtmDqX562+oYmNOjgmp2NCXdEiKBFLL9jiE=;
        b=sxgWLyw78ZnTYtnrToH8s+QgxLIYgccDzwgJcAty+lemQmk9W/m1V/kVgQdRrl4QR6
         j+eMLZJY7mW6eaOcemaxnhBFtrMwD8H0wujPiSkw9MFwalttcslSnkw9cAYsfEgxtC2J
         pZh7fjsIAvKZ5LM81+G6L0HHsZaCaNNV8oY0wNu8TsLQotP2ED7nFb344WY6DPG4BPFL
         ZiW/a2KaxPAYf3yZpAu4qfX0AeI3nwCECV9TtW8RtES3X3mEAW+x8HI47q4bMZjXNdWf
         3n55XZaal5jshPG1xHgKCw3xYK4KNOQHvG7y2cbmw/RQupkcqy3+AdB8xBzuxPhDnYVn
         F79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936917; x=1797541717;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XSy4BFEfAtmDqX562+oYmNOjgmp2NCXdEiKBFLL9jiE=;
        b=AdOvtuKOKMUlbdBRk9+m0xNLMiBDHQTMk6r7Mg//aoCeptP+sSyLEqT7PjgFOjiDHl
         XGtkpMGibzFGZA/vh5OaS6MYImJYkZ224hi3gQkLhH/A/8H+3RGYu3GoxLNJxvRgWeKo
         VsCG9XjHy/0b7rlLniWkEAAfqjDiL46wlc6qZ3Tp90v0Gss38e5gvDQTli5ZglOzQzu9
         LDkN7Va2nwa6NZzBBxhgKUucZsX0wePOjRuwiYBvLhKi5e2LpKbEib/KJiTJXQxgOm1+
         sLf7k+/Xxk9X/blF5LQDsPGWwYbMIYtqZ9HYLaFlDvdoWtNE5/ft/ihYh5L7XMxBBRbb
         5eOA==
X-Gm-Message-State: APuU4Z8N68VXwAe1sJreHPcLbReQIBDHXpsL6rlp3r/OPHpyhpacPR4V
	3KUnyUSECLP5H06gbFM9Eno1d9DLaId4cC+f3QBbeKLUwhGeIovX8pl/aPklIQ==
X-Gm-Gg: AZFdTZeSG3o39GZfbnm0WEekq3NI6VWtNzEVeVIsh43Ls9g7yHFqVeKQZ4TnVPPZsXv
	l1JtXk5h+A4gElFSrTKl8zoVluS+/BhQP9+jLqY5mEcEVQrwEX4yfzdoScnunKuRM+3ZkTj0kej
	rHNN6AbMlMwLA0ypFKUXnX4bZVlZqY43C8FvLhrXp8Mhxu3B5BIKEcRr74SfxMbaYBsw9S8UhKD
	J3Fp1qXagD36MMVyjAIVxHTQLSToPh9SpbvDq0eLjd9CuGy//xLAKqa4z/oC/o3i6r2SRSpFbrj
	LrxNHhe+cnLDwqfR9wj0aQc5qBSrD7q4H2nxU681xK7WOSO6RAy+Da+jfHD8P4roaB1w7nqAfZ7
	3obZHM8vNhXdz+Mb2qk85xdCfgt+08nmQ+P+vBH0KYpE7AYdnPEIVRUjCSnoCSsmtc7B8nDkE6k
	q1+hMzatyDRoWC+8D2/T+Fdp7y1JpFJPn+9II2D1n+/ncvVqhcYYRqFdOewLbz0U60FSRvKZHg3
	Ecylhz+gL1QZEdurG2ClZadZsZFW7L8qQYiAG0wP0DVYroOdP4yhj60Q7OwOBc=
X-Received: by 2002:a05:622a:414:b0:55e:98bb:fd1e with SMTP id d75a77b69052e-55e98fa98d5mr15634381cf.8.1796936916947;
        Thu, 10 Dec 2026 13:08:36 -0800 (PST)
Received: from [172.17.0.2] ([48.214.53.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a56394esm2522421cf.4.2026.12.10.13.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:08:36 -0800 (PST)
Message-ID: <6b1b14d4.214485bb.6ca65.570a@mx.google.com>
Date: Thu, 10 Dec 2026 13:08:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7674825278386639563=="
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
To: linux-bluetooth@vger.kernel.org, luob87709@gmail.com
Subject: RE: Bluetooth: ISO: set BT_LISTEN under lock in iso_listen_{bis,cis}
In-Reply-To: <20261210074916.512-1-luob87709@gmail.com>
References: <20261210074916.512-1-luob87709@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7674825278386639563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237917/

---Test result---

Test Summary:
CheckPatch                    PASS      0.82 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.33 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      32.25 seconds
CheckAllWarning               PASS      36.18 seconds
CheckSparse                   PASS      38.72 seconds
BuildKernel32                 PASS      31.71 seconds
CheckKernelLLVM               PASS      35.39 seconds
TestRunnerSetup               PASS      769.19 seconds
TestRunner_iso-tester         PASS      14.21 seconds
IncrementalBuild              PASS      29.77 seconds



https://github.com/bluez/bluetooth-next/pull/1333

---
Regards,
Linux Bluetooth


--===============7674825278386639563==--
