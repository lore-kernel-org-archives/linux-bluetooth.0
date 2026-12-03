Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324127;
	b=0Q/YBSak9ajVsg9mcdInwS+/+Uw5rOJaoCaExiQGWklwNZnSWDIHDSuyEmCM986aFbPU
	 bDWeeDja5TAyhVJfY3xv5In+gV0N99YhWePC12ou+ApdM3fpnuC3WB1PG8KTL+RCfqR6m
	 X6KFVNXrwwsB64nUW+QHpgtJqtRhOloHC3wdqh6QvYCETjc45Kp4bzSv8eDfhDn62+HNd
	 JXRnz25KFqL6a1IxM5NjJVmYhjpd57WjJThtG2UL/O/Cy1S0MMi5XVMX5QK1g1xhbrQVR
	 IYkloHYg3OkS0v3CDT/mlqzzj+cVJ67n6TobeGUvEooVmLAoR/haojpO3lGHEwyT89Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
	b=aj9l8TpZqDyUs4vKVd1sfE69GqLOV/zFCUN81d/jILCk73UkFFdvMnzqYaugM6CpP4o0
	 ennfunEgK/TQbHAeVzBKhPK+b0By4Kde5MWBx2rJab3j3hA++TmhH2JZno6RGPH6e01m6
	 9Uffhao9mCmrEvhLddsrdVZKmnGBLN99rANAJLtO0zgHJLeYTWh894Aigt4PpflUJTIML
	 uAGyT1tl10lJGfD0da2ag4HKJqsW/5S96J1YydYwIECGgx8GU2WX4v0tpLxPcv7V78ku2
	 AaKQZcCpgskrdZgaMGGaPWNYBagfMfhLqXCfnnSLkGEXXwLJYL5InuOw8vtnCUJW/0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnTgaYkr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D087A606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D087A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnTgaYkr
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b0d126f631so829147b3.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:55:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324126; cv=none;
        d=google.com; s=arc-20260327;
        b=Y1z7+dYndq9kEMvSSUauPpNaLK0IT3JdVKvapO13zsLtdWx6+ZtJKocFeDrCnSQNio
         N56YTLSTdw9J+mj0Qtl120WZQgy/hm1vRuEr3RpnULlP17tN7pG4Mb/KyQCyNsqRlOYD
         wP98/FCjJs4BPXlV9y0fAlgHW46fUE3nT3p4xOF96Y7wx+3yolAzJ6esAk+VGpYq6mZ7
         rIwTz+X+4XZhyd8Nr6B09AFFiHVMJzNJIOXoMBVM+9PzEt5CSmnlQXfiSzuUDxOmF7Hk
         WVF5iz2dVnSZ5zAx2P7lSZIlgqMCuduzlfOVJl6kLsov2ev449dFN3nd6iSrgYRWm+Ih
         I/1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        fh=CijTraaP4At01RK7qnW+cmU8tMfUN/p1wYsA3Qp8WJI=;
        b=pYc4azkpfvXKCx8pzPcNKRwnohPykNXmQwPn9R96LDomXMo/WBCcBrUHEysr7d6LOB
         TIWddfZGKS/TKRJST7DSvTbtI93pY1ECKzlBxytE8Tsz/3CNSQmrDrqLdNNmgSftd6IJ
         ka7HaJxNL8o/i72tSgRYmrtXp0B0tIGHsiF8unLrHdLTlVoSA9F3CeVG06ns49i8kCXR
         xZAOtCzRDDlJWnzO3PvZsHzRh1cBdX2AYIB9idYfZ8n7N7GRNohK0Vd2TwH5S0eX6X9G
         D/1U1x5Hf2+7yoDh/yJynUBF+Zqz7bWmNvGQtP1e/IRHGamF/aV5fWZloE4JudUiIwkr
         OWpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324126; x=1796928926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        b=FnTgaYkr9PjORgD8Qms9StpeJAhsPMQniFqQhClzhNDSrh6SaKPe0+ygtB6tYMGi50
         SZ2JLqPgfukJdgOlW4DEjDQqgx44H3Qjykdl95cdIFxvAjvIdes3aYkf0loYPkPL/SUG
         gG9c23Y72UohcsqbBUt7WVtYdvp0SiKgJbJvKtWiyZjuYRlVNmQhxhWkuEk7x9ha1Dob
         ekUI3kRnU+Cr6xhxSqkX4h9Aj10mDPrtbiEw6ZXVBeAGRxLwPAfcGH+4R4JAPoEwQtf+
         sDVYOAMus2Fti6lLSLQjZYJtkUloz+3l657H+GwIuz69nTGdc2eUxYsDwttyupUIknft
         /hmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324126; x=1796928926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        b=mWoA6iyF8Ap1AVfr6wKBzy+dG/iqB5FrbhZFjMF4SqW9Pi94wiHfRzMDRNxYvIfE9O
         VeFEnWGjrXxehEpeSGXDdAxaVBDAlWrqLpyZVhV0PpzgXw7fF/z2yWvtjsMk5oiwXbL+
         2nvrmwS5xeF++tNia7fNaRy+H0JtUAP9Tt/RmENBgHN5Y65es9rxzUMJhuzWQ6RfMljz
         sC6H5e69wVO5qUCNe7hnkamTz6Ub0GZ40YvMCqfh7xQrDFGZI2nLEn6h5gECcnRdh6JT
         Pp6Iga34bCfEpR0WzuevsNOzJdL/0t4U/59AfGs5TxijXDHFVcGIrFQj4h6Rt1UlUQkF
         B9Mg==
X-Forwarded-Encrypted: i=1; AL+hErGKOIcECP6G+ydUOiurtuhtzjnSVx9BVZhvwPLkP0kkz/v40wP82dXpYOzi8PMQzYKLAgu5yOlcENXbzxCHAMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HAzGAcRTjDdh2frxunDJGBEpg2Z2DBhHp930t4dmNJmmRZeok
	75oORj1a/kjW+tzigBQ/kDJ3tfqaEbW3IxRhlDsTfeNPiwxcddXeZV0wG9Mfvnxbysr0vATld9S
	cCJq8ApBHsmC5BINazu/huQ+KaS2QThIvQlQs
X-Gm-Gg: AZFdTZcVcLkkVduOTKFSD3zUn7JH92kHYL2yfN/JExvH48mn4tk8UUyW+Kr/hOQheIV
	1Zp/04ROX/EIEOJ/3xIhxeZUnuFghhycS5XEv1kh3Wx4wSs9Q9oE8WWdmhIQug/M125m4nFCgDJ
	/JKY91u2+qNlgPlAPJF+ciOg5j01hPeBgbk3fsFh3j+6rT+optOxi9clXvynu1RJorLfLgXPvuZ
	B4i7nRFqnN+5DpnU8skqXA3mhxmc9UbeXA+pFuqZGYxCFP9iIVUYRmmMNlwMbxVZDXlJxn6dqxx
	LZxnMHWFr17DH33/xFzhQ+JxAkkct3D4NBbcaqlN7o/9hy0uB/C4rNNo7zm/Q4h24KPDWobYfRx
	IQ3tvu6tApa9ALAiKtBme9kBTgacMgrS93AveZ5T+GxrV3nf05AWmzK2CJ0QjZYau05VHzC4J46
	cU4kVCleGuBsOS7oXEPZBak5Z9MCAJEC+nHHZjsP0+5qHOpnonFjszoXjyasM=
X-Received: by 2002:a05:690c:6f91:b0:8b3:1390:fc1a with SMTP id
 00721157ae682-8b520319601mr194175347b3.2.1796324125733; Thu, 03 Dec 2026
 10:55:25 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
 <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
In-Reply-To: <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:55:12 -0500
X-Gm-Features: Aa3M54oBhZS8V32IbNK0RDRV4t7N6f_txxjuarYDzic6dhGCu4fDnPGXST7oyUk
Message-ID: <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Pauli Virtanen <pav@iki.fi>
Cc: Sasha Levin <sashal@kernel.org>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pauli,

On Thu, Dec 3, 2026 at 1:52=E2=80=AFPM Pauli Virtanen <pav@iki.fi> wrote:
>
> Hi Luiz,
>
> to, 2026-12-03 kello 13:01 -0500, Luiz Augusto von Dentz kirjoitti:
> > Hi Sasha,
> >
> > On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org>=
 wrote:
> > >
> > > On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrot=
e:
> > > > Can you give some more context so I can try enabling it in our CI t=
o
> > > > avoid committing new code with this problem. (No need to respin jus=
t
> > > > want a lead to enable this sort of errors in our CI).
> > >
> > > It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends=
 on
> > > that and defaults to y, and drivers/bluetooth and net/bluetooth alrea=
dy
> > > have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unl=
ess
> > > CONFIG_WERROR is set.
> >
> > By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors i=
f
> > I enable CONFIG_WERROR so I assume this is just checking for new
> > errors in which case we need some sort of history to compare to.
>
> There is LLVM build test (CheckKernelLLVM) with context analysis +
> Werror enabled in the bluez CI.

Is that using clang 23? Or do we need to update the container to use
that version?

> CONFIG_BT_INTEL_PCIE=3Dy seems missing from bluez/doc/ci.config that the
> kernel CI build tests use, so the build tests are probably not running
> for this driver.

I guess action-ci needs to be updated then.

>
> --
> Pauli Virtanen



--=20
Luiz Augusto von Dentz
