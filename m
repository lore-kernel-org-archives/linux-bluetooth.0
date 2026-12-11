Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005444;
	b=fDAXTkvVhelca/F4gEFDrojsjTyLePuGpB3r6Z3vWMqVxbL21pfoFdrCrXXBkuWypxr4
	 IkZGHzBP/oTmDriZ8PC9DpEt2nnQERBXqk9TdUW+XiL0m3MrBr2+0LLAsDuqYbb/8y4Sb
	 W1ufVGg/xlU729ZBf8XHOXOJQ5BiXniIfHQvEJL1EzI9IjPmpE1CI4thafWtanpBb8Y4T
	 5Z1UkPYYosq2qF3QoFnCRVTx1KD3psFulJAaBIrYUBcTgMlTSKGwTcs5EZZgL8MLSxwMK
	 a2F0D6blmKwL3HoWkrFD5WMrCr1b+LU2brONwcE8G1cyQwKJl2sUPrfopNkIb0smFrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
	b=sP94/Sn6wNv0WV9UyTKpGrKfLoBACbX8IxJxCjXd9o7Kv7c9w9n8g/feVrejf/wMMbNt
	 Zm2ANud4e4JWS0Ittu0r9nFI4jGJa/KSEWwU1wkm4Rh40QaoviXtbiUDwddhfEhE4jcLp
	 YJXmBLVO4wQtxY2rgYzDdla38LIZPWhR4RPc3cQWym1ET8hJVlFyqzPMRZu7R9N38J5Qa
	 MIQA64WqeXol7zM1jm/GpVjThGH4Pn7jsZ6NgEdmipW5AVoJ0oacm+CRd2v/QBYmTKS8x
	 13Wu/peoYRLxkk4JrHJE4YmNoGJgvK9cBIVlx9mCw8lgD2uaMv7vpmulqPX90gLQ87w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhaVPBEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FCD606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FCD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhaVPBEJ
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e2fcc300so11688297b3.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:10:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005443; cv=none;
        d=google.com; s=arc-20260327;
        b=mC49D0yWx7J+cie7+Un0JnxqoOjDLAB+TZqsL9Sg2//qlg1Fy9oavkkPCGeF2Hzjem
         F1hoG7LQiKyX3QJBr5cfQhKX6doSJAGNWrsfNhQgLMon2birpYO6nYwhvsu/eYymzXfw
         KSLKtPVaGdx89hSw2hPe5nAjqVPPCLq3siNr0+cd6lRD1mT3qYPHGDGQueNGeB5u+YqV
         vEK8rJ38JHXxIqj5hhJMXRQRPcGjEdRfelAtHBi9VcMmjAPY9ona8nxTMjrICvYpJZOj
         l18+nrWAF8Rgt6OFbMxav9levW93/j2Xjhk400c2pSaC1tTSUhpGYISXkc/1WvGrqwzD
         NPxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
        fh=ktXAhtcY5AH/rBJlacpuG4XcSEljeWO3B7ajCkFjuCU=;
        b=CQu08NVNAka1GgE2A6cGtyh5L92t/3dtf+4SNdIgzPE4h04hqgZ748bcUtRyEaHhUZ
         G6o0e4OcJ6SR0Ctt8mPJQNb/Ie32nODvvODA3e5ZfcucsZoFPbuzm4yqvjWW4DO0yeTG
         BAEgwu7gVV/2WG7J+paSuiY5H3lGVz2FuD3oUwWE4kckJ1QoxOf0FzVuigFaZd2gF1ze
         61EHYYp6QA1C59XQijCABYla+meiDWmS19tciEpC16NVTAf9tr8RGtVDSKSE+sug+jqL
         q57kUPFGf0y4lWjIFpSTtK0+3UsflCboaA6W0MrD53Qemwqz+K8oR9HNT09b3B/Q8wTG
         wqJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005443; x=1797610243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
        b=IhaVPBEJTeL0XysOe0asxDHcLCyybvDRz0yog/WDLv68segCTmJ5lAHLYP9DQ6NRXJ
         JENcsjaeI+DzLMVpkmzF11NNNAhiTbZt4VKmZONZ7ticUQU9bhkwdHJTVha0tpuypn08
         AMjd/qvn5FvmzBZ6UhyPQYsWyR54e+sZb5cod+c5KtpHKSu5/NJVYOALO6k92MdGVm9v
         vhyttU/TGxiiEXFrd2XMw8Hch6jRL8VBPniKVk1ZMd6KrM83Yk32pKEsPg5cSbqf1I3p
         RHlyC2mCzLwDgsM9dQSt1GXNiMdiyqUfYKnEZfniz2hr4LiIMFHdzXyEmJqzVgK3TEjY
         60kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005443; x=1797610243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
        b=JabcCd5XtpATu1hROiQQ6vhs1VZNvJfQj75Pcnpwv5M9iyA4/X+IcQQMUDuTT8DIZ+
         H4jydmzVthiSGotRHPUQeEUyqDolFRh0q+G1JuRwZ+vDmszAwKR2t7DdHjXTH8q5bfv2
         veluAdG+HYh5XpkN8zK/cKrL87+jBhxNPKpojk6J6vEDOwpDZuYrjSZkx3nTvEVTZh+o
         d46Le1QvUikN3+4dqoKMWCeL/rvZspmYcrO+Vj0tkbKsdNNtLF9iob1+PWRNrsGYxmJx
         zN4HPjHvv/IJrVMJjBdD4ql0X+KVoRytS06Z0jOQw1bE+V9XQLhfFepg3G+WGQUzaq3K
         PZ0w==
X-Forwarded-Encrypted: i=1; AL+hErHH2bI3nXTqXFrEo53YceseLQtr9gNeDUPDwMsfuw9bNhTDRCG1gEO5lGGuwHx6MpQzZSxeQkT2SrR1D3VFd/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwYW1eQ5BZJGL0LeiR3LU4mHnfxmNSvNm5RUU6YxW6ACW2Rxmc
	0NafjpXLZ4d2oC2M2RYD7RWY6pUU4QXyvIWMMUTu49qe2vWDPA6V4dy7QjjhKaB7Yf/OxoCMlfr
	w/d8cjdKAevvn62Hy8BPP6IAjdaN+nIE=
X-Gm-Gg: AZFdTZc/RGcuX+/tU6A7ylCNhbuXXmeC21jU0e8Op6PHfYiFpwe8Slc4j+UYmIGuXQ+
	ruVHm7YnoKF32FEzwbiFuX8+L+9BCrwL1KxDcuJWIoCZlB6J2pJGeguX/OZ24Y3dfROWhZcV5zG
	qYh3GRA6p66GENirWC5Yo5Bta4BcADziFa+Z4kaKpbTUvRcV8zdhI0EGsb1BHl9K/exOnuXKn5K
	e7gClxwIQ1FbrZN9k81JPm1u3luuPyMzTV3QWzW6T3ADewcrNc42Qv3q4aABMDXYqfkAGPF+wIp
	pdaZVfK3UJMYpw7r7x9rIQJGngPEE2+YRN8wYPeIUGQtUyzqlAw1SeA1I/Zuh19uu2z3yFpvdRp
	hVXP4SXsGR7+GmhM3WCIBHcsJOQ//KdKPHABkkrDIr8z7hTdmf8T6QsIh5RUC4pKzYoi4rEoEwV
	002eg8S6thzvuE6TS8YsYBudGzoLAPRWNd0GcIdKMi0mQPSfGce9wFahtbojUG
X-Received: by 2002:a05:690c:38a:b0:8b3:59dd:11bb with SMTP id
 00721157ae682-8b75ead3102mr18486107b3.32.1797005442657; Fri, 11 Dec 2026
 08:10:42 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209172216.3169356-1-luiz.dentz@gmail.com>
 <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com> <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
 <22162415-b6c9-4181-b940-65b96f8c4e49@redhat.com>
In-Reply-To: <22162415-b6c9-4181-b940-65b96f8c4e49@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 11:10:31 -0500
X-Gm-Features: Aa3M54oJ5m2opffRKJ2Bob5qIdFoj7QLi1F9P5kzwZKaLgGO6__KCcmzsTYNZLs
Message-ID: <CABBYNZKzWWGP55gt8DG+NjRskU+WgrakBesqGCTK=Qhf2A_-vg@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Fri, Dec 11, 2026 at 10:48=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wr=
ote:
>
> On 12/11/26 16:14, Luiz Augusto von Dentz wrote:
> > Hi Paolo,
> >
> > On Fri, Dec 11, 2026 at 6:23=E2=80=AFAM Paolo Abeni <pabeni@redhat.com>=
 wrote:
> >>
> >> On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
> >>> The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da9=
1faf60:
> >>>
> >>>     Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session derefer=
ence (2026-11-24 11:54:40 -0500)
> >>>
> >>> are available in the Git repository at:
> >>>
> >>>     git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth=
-next.git tags/for-net-next-2026-12-09
> >>>
> >>> for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c8=
45:
> >>>
> >>>     Bluetooth: L2CAP: Keep credits from completing security upgrades =
(2026-12-09 12:11:10 -0500)
> >>>
> >>> ----------------------------------------------------------------
> >> This conflicts WRT the current net-next; my resolution would be as fol=
low
> >> Could you please double check it?
> >>
> >> Thanks!
> >>
> >> Paolo
> >> ---
> >> diff --cc drivers/bluetooth/hci_qca.c
> >> index 158f294c1890,f695fe3c70e7..492db07b967b
> >> --- a/drivers/bluetooth/hci_qca.c
> >> +++ b/drivers/bluetooth/hci_qca.c
> >> @@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct ser=
d
> >>          struct hci_dev *hdev;
> >>          const struct qca_device_data *data;
> >>          int err;
> >> -       bool power_ctrl_enabled =3D true;
> >> +       bool bt_en_available =3D true;
> >>
> >>    -     qcadev =3D devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KE=
RNEL);
> >>    +     qcadev =3D devm_kzalloc_obj(&serdev->dev, *qcadev);
> >>          if (!qcadev)
> >>                  return -ENOMEM;
> >
> > Hmm, I don't have this change in either the bluetooth-next or
> > bluetooth branches. Did something land on net-next directly?
>
> Recently, only the PR from you.
>
> > Anyway the changes above looks correct, we do have bt_en_available and
> > power_ctrl_enabled has been removed, it is the devm_kzalloc_obj that
> > seems to be new.
> That change comes from:
>
> commit 4dd10fbbeb9c33709edc89916e19c03c780a0751
> Author: Kees Cook <kees+treewide@kernel.org>
> Date:   Wed Oct 28 23:16:33 2026 -0700
>
>      treewide: Convert devm_kmalloc() family to the devm_kmalloc_obj() fa=
mily
>
> Possibly your bluetooth-next base is a bit old?
>
> In any case thanks for double checking, I'll use the above conflict
> resolution.

Yeah, normally I rebase only once RC1 is tagged. Perhaps it is better
to rebase before the net-next PR to prevent such conflicts poping up
to you, in that case I will be the one resolving if anything landed
that affected bluetooth code in other trees.

--=20
Luiz Augusto von Dentz
