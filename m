Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139812;
	b=hPrHhMYtxxUDsYeTVvujMGzponp3rFYX5IWq6b1Uh366rUrxpvZmezl1JklwMpEgeaEZ
	 hY1MrPSlxIAgDYMjKQRDwAdyoqgGC8zlpIMgVPnKHHTDN6eTxrDSndwqDwHCTmqBN+E6h
	 gSWcYc8vvbomAXU8ViS0n/Zjjb7pZnGjScfr+lu1PDstV2FyOLuI/2gatifMxTY2FpI8s
	 Bqo4XOF8xaNdrdo8X2of/+5PWwaBov60QHe2i1efsK+OS9jpsGN278AB6vngP/nGyLlzt
	 lR+DlugZXEIblIa6nKWxzshaFCcZCG5ep50LPMBaS5yeK3wULjszKIYbWFUD1AYL3qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=E8ZJJ/Osoe9nrRFbLZyktPJc9IVGEU1Mk/ravH6PV4I=;
	b=T2yGJ7uGKOlL2ZF8nMciH6mddPBt24WfHhRo4yvtbfoEAf/rRJHYzihmWp6erITguxHA
	 S/W1INIsvjtnPzD6vF+WqDHiS/7HXltNyQ+OnFnIJ4gzBKbEgXH+fWxOfV/g3QIyeKz0F
	 7kAyTuSpmldK5B54GWsv1wFDW7ptkrxtlrewStugOhhSQOByA7ZfPjBDWA04I3DDAUa4K
	 yN2mwuookp7GJROCMzC21TRNu3GkEBbIGIRJaCQjgJ+n1cPW5IHCBuWGu0bLgs31OHRIH
	 hhHa53I3iZk0f35ikdz4+zh/iYJjkQXgQsm3nlZmWYP6YKsbpkfrmwc/ksI20a5vxhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOZkohnn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E13D606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E13D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOZkohnn
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso12700635d50.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796139811; cv=none;
        d=google.com; s=arc-20260327;
        b=CdpZ1+g2i+ZROq4wpvBSR3CH78LwCHn+iJBxQR34v0nBmxFKMLD0rYZ/J//5gxQst+
         c3U5zP/9GdVV9glIcMsQGa5Py25MB4Hae2WS2acEtb5cF9PmnEf2NtXQ8NMLawTdqpat
         zA1/pHy2Vda+dto8YWkOtcv1nKJYwWoNOnzOcbky01Sr1dTwNm1Uybqzdy8GmK/SQ8fJ
         7auGT4Fac2/XwlXZwhdmu9WmJk8OSUrsQIQGLmwGDpr4cZov879b+e41wwvVcTIEbNra
         cziZMUO5IMWCqAUIPvCsjokziwb1JyCYSgFZyie1+6mpCOAubuR22uT4YIyh6Nvrpa4E
         6Imw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E8ZJJ/Osoe9nrRFbLZyktPJc9IVGEU1Mk/ravH6PV4I=;
        fh=fJTvNhOwO3AM3tYUbNMUqA+BVc/up3gAa8zqoR5nDD4=;
        b=W3GbpHiDVRY2oeZbKUFmQRruVT/zUXddRhhUNNxb/tHpt5cHFskA2IjYt7cP75/CKq
         BatvZ+ydFvQ/kZooD/sibLUAJkIo2cs8fA6iuLAKzjaEixrJZF9DPuUbsrTSedpU1wr6
         u30R13OCXSe+Hbqzgc9a/+mUVlvDmjAHl/UHfWD8RGNLtg2uJ+Xdq5SCycVG9TEpNmv6
         5KbBDCv84bVqDMx/kAfvM+FoFcxBH36ChdpPwGVzXVJzKgMUQlLY3E8urROyUq7FCsC3
         giETyKZVVEM9qsCqN8MJHpimWLn/DXjCvCHu7xJf2clSCefpYgAT7ABjWn5uaz3Pc18M
         JM1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796139811; x=1796744611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E8ZJJ/Osoe9nrRFbLZyktPJc9IVGEU1Mk/ravH6PV4I=;
        b=IOZkohnnyDY5ch8RI/p5PJ7d7YI52B0FmRN9ybXtwzbHGhBPko0vBhr56D5J4K6vAc
         YzPOa74CKVfDURIaCA8BxEyjdpe0+FdH+OXro5b3ijOLJoGFn26SJOEf3G57U0Hg04Vp
         HBhnyo/i6F4Wj01C9LtXttyk4XFkDVMnoXjRORoAWN55s4xCLuZn6UW+yNKJBQ5LOLeJ
         owJLehD5dvo2XnM3sPBbRKxXSpyS0Hh4MDUm4Re3p7rlObi8SrpHkHjAnTkCfOstLBWk
         3Q122ZEo/UDbMgtS73VbBDax2BrRFldOFVFggHH2x0lsY5Qp5n3b/4w+4iL83hxT9g5n
         64ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139811; x=1796744611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E8ZJJ/Osoe9nrRFbLZyktPJc9IVGEU1Mk/ravH6PV4I=;
        b=oYwL8U14KTHvAxYFb9i+JDph845ngDElQ3YlOUhlWkbAWbR413vlOVNNVu+9hZ0qOb
         8mIxjVLbNfJ4tWLp/ie15qlPv2iJ06o+MtWNKfA45d5cFuFcV5NgG2oBKXduB+oDbn79
         0xD9+GNz9meHMMVLiGuzyqDJQ2jSiiXQwfU9T/30YaQk4gS/FzjjT6vJmUhWb2OVFGQS
         EjDKtpkUlsEq5K/2n06BaKrL9ezko8zRnj+Mq32gVyw+fXUoXgOMbE9zwPSzUjpmpeX5
         QD0XkvGOocaamI+HifxvZ+2+5xA0jSxAtCoQIm4sbydmUWsYZR4cEdm9uCHGoisGChhy
         wQOQ==
X-Gm-Message-State: APuU4Z923y3I3D0SWA+f/DSLvOyGuXJrd2spgwi/+tqAurs9xaI5XVD0
	tdRcw40P3/AjNbcZXs8H0xGPPbvArdmJVa05l1DbreIvJNypHvEGYh6sT+7ZAjYKtaPXTAEXC4K
	l+sWar8sepAO0dzHcfKHRqxj3bPQA310=
X-Gm-Gg: AZFdTZcbGpJoEXzCxtJCad/d6gig2fltMn3ly9D5Jw1QKsIaARLX1/Ur0NxW90/UXWS
	XL+Ixkw++PEi92itlEVT+wDRZTBFTXtSYTBaHjAMlKL8LNiGHnChO2p4djLVtAD8Y0KOQTBoY/D
	Lpx1AGb4wlMFhRcuaP0wpKpz0tWaoAqZxChY8r0/T6Oh3sDYyGF7eabxXueTMrXfdnZvtQn8ngz
	ZAO0ZMk628fW+/LPj37S2AW8Q4+H1zarX4nyuuZNkiet+4UeKOVzmr+MlGhSUDySs+lfBf6lpn5
	WF4NxuHYAe7wVdBs/YtL+TLjxTnoBP0dMZ23RUPGnOKrxXt/Fv6L07AThHUZsYsXAdJOQ9JVsNW
	j2eR6c/TUYGCTKJ4SZgxHKxpRCQ1NBBtTcQBiEv0J59g2mHOu/2dN1C/ZZtpzeoiZhQnyq8jbVd
	HXup9PSGDywxMjhWG0q/Mj3WUZuf1S6sAFnvMq+SgFzgiBUsrEbv9f8HojatQ=
X-Received: by 2002:a05:690e:134e:b0:67c:f0d:82d0 with SMTP id
 956f58d0204a3-67df42c46c4mr15193515d50.11.1796139810443; Tue, 01 Dec 2026
 07:43:30 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127085525.264299-1-rolandschober1968@gmail.com> <20261127213736.121774-1-rolandschober1968@gmail.com>
In-Reply-To: <20261127213736.121774-1-rolandschober1968@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 10:43:18 -0500
X-Gm-Features: Aa3M54puyvCod7-UDh_ycBxsa97xUKFJ-tRwWBN_Ap0oPLXvD0mh3CFNNT7hbLI
Message-ID: <CABBYNZJ6bah5ZFfnriipLF_SLkn9TC9QHawUU-_csa0K1kR8Tg@mail.gmail.com>
Subject: Re: [RFC BlueZ 0/9] Periodic advertising and PAwR over MGMT
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roland,

On Fri, Nov 27, 2026 at 4:37=E2=80=AFPM Roland Schober
<rolandschober1968@gmail.com> wrote:
>
> Hi,
>
> a note on the CI result, as the TestFunctional failure comes from this
> series and is not a flaky test:
>
>   FAIL functional.test_bap::test_bap_broadcast_earbuds_transport_created:
>   AssertionError: Failed to acquire: org.bluez.Error.Failed
>
> Patch 7/9 makes the emulator answer LE Remove Advertising Set and LE
> Clear Advertising Sets with Command Disallowed while periodic advertising
> is enabled, as the specification asks for. The kernel sends LE Clear
> Advertising Sets on power off without disabling periodic advertising
> first, so with a BIG running the power off fails:
>
>   Bluetooth: hci0: Opcode 0x203d failed: -16
>   Set Powered for hci0 failed with status 0x0a (Busy)
>
> test-functional power cycles the controller between two cases, the
> broadcast source keeps its state and the next case cannot acquire its
> transport.
>
> The kernel side of this is patch 2/5 of the kernel RFC. As it fixes the
> power off of a broadcast source on its own, I sent it separately:
>
>   Bluetooth: hci_sync: Disable PA before removing an advertising set
>
> With that patch alone on bluetooth-next and this series, the broadcast
> cases of test_bap pass here again, and so does iso-tester. Patch 7/9
> must not be applied before it. The cover letter said that the new
> mgmt-tester cases need the kernel series; that an existing test depends
> on it too I had missed.
>
> The failed acquire also shows a use after free in bluetoothd, in
> transport_bap_resume() (profiles/audio/transport.c:2221, read of
> transport->state after bt_bap_stream_enable()). That is not in code this
> series touches; I have not looked into it further.
>
> The two GitLint findings are subjects which get too long with the
> prefix. I will shorten them in v2.

Copilot flagged quite a few problems:

https://github.com/bluez/bluez/pull/2937#pullrequestreview-6121161646

--=20
Luiz Augusto von Dentz
