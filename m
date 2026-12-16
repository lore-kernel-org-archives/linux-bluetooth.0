Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435382;
	b=0oDqDkEPJf7Yd0ku5z+aC2H01BvNwGJK4VXL0EYCrWunRvpzFUdpaB985Dj3mhZeTsnR
	 jgmd+skzGL8q47hhD360CvozFOpnURVq7OSaspaN5AIblxi5JcqOF/7qP2BnF3ChBqiuT
	 6cCtmrg0NZ1tjZJ+vkJFJax3bOn1O+Ido/xe46K2T4m4sJDGAVgcHVZekXgO4IqWmXxQv
	 dzQKLDmSqNLm9/jU1oIML59Ak9IcDYlHo12wHqSeQYAxx+Cy9OsoErdGcj39TW6cn0CXd
	 p+AWmVJ5l69TBvhm96WSlgFMjvJDDDDnq6M4TG5NbDLB1hNE0rzqdBq8mPLo3P1T5+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
	b=ZZehHip9ilsfA+/3ErWcJ4uJxJu/LY756TpHK59mD7vakWmQbDgeAxUs3vYgTsRHldpm
	 DPIuQgczL7Ozo35g2Y+DoxOtRrhU6haltO2cB22NOc9U51AuiiPtIXbxQQ5lx50X9h6t8
	 uZOKxwDt5yFHRrGbocztvFLF4iyd0oeq/cYu2aVs0nKoEnZmVpT1FmFzQsJCk5m/3UYfj
	 yFHleSqMIVaqG4E8hMRG/8Q3oCTFlyfMSbI0W3n7fic/uFyXCQQ7sXeqsSC6lBDFtvGGD
	 0zbyqNZvuFR8PV/EPDj3tuDXiEDl1P0hT2r+qYpaxqQqBKCRKtgxWbZfwug/PUwMdxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLVQ5kiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67BD606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLVQ5kiT
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b0717916so435213d50.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:36:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435381; cv=none;
        d=google.com; s=arc-20260327;
        b=dq12vX2wcbgM61qenvB52aiyYRcI4EYTg7IuBgxDIOHzEmqkQZ9q+4Ll7Xkn7codhW
         ZGzn2b43ZUn4z3X+yPChgJ3a3KEe0HwIBAiIlGUWUHFGRUZ7Ok+QPX7TgHAn0xuYj0q3
         RzVNEL/fzNxSoCRGwx49KqJlepffaY61BexCZEwgw+GNa4NeyX/JF3rqGyp36+Nrpqjr
         oyc84PN7GDcGGOUuWTJf/PDR+mDysa6JsUr7togIOHpG+mHzwR8nX1Fwpc+NUkOUPjCc
         rWjP5Mp+iTj8oQK0RESY4bqSPg5//YssNvrhgdPnp4e0WQDBqTG5fwHFRyj/QZpls8kY
         lWMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
        fh=E/Vt3qnWYqHCawaZQaZmIDPYtUllqhzEgJybu6KiMPQ=;
        b=iPgzg87TzEfbFDBN1ACBiVn0rGXZArrPwENgx6YMT2xozMuDC3vHxoD4gGv5NoqH7U
         x7vzq/HTzJeevSNOvpcA3dIkhg15l2FUqqi8XiA94vD/Hgs8cKmd3m7qAvUO+PfEINoM
         ATwcibZ0Olez5ywImqAS+87+y77IQX/NtMcOtYgJDhuCYUuG9Zhbtbe0msFb/3X4qXeD
         uPMMu2PpEHlEnOD98CQf1TNrwHL1YhALAWhrcdhITc3ZGeiCjCegQvcMYvfek58RFL10
         +PEumMd5lOrSPRPCSnHLLyIHByTeMSCamkj2tZ43Q94XzBC6VdnSH3tuFzMgYSOTLW0G
         HtFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435381; x=1798040181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
        b=gLVQ5kiTe60WR0Hgzzo8OIsLRo+3n0Q6vxFBq3vov9pkIyZHKfhNDcdlFNQXDFtpQj
         AyTDQyTqW8lf0NpV50KplCjWRLv5YcUHoFBzGQIeTCTU8WGkbqlgREMGRsach5IYR7db
         q+cF0GAFg+4CgrzCqH0b+gr+gVIHGSNFSekixF4oBEbKu3M7ZxAmxAJyjTGeUIPv8vjX
         nQPDoj+FnxgeoCNBcEDgO2zEUXHlrAcYhz8AUJ/SuXn85Uj9+7LSG6k5g2+Li7NIDNNv
         XhFzyP8QRij12hGWhnklUs1e95wjGCjDRS/7UIQ8ulM5KZOYIMQSqpQLOC7xzdA7JI/g
         DPsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435381; x=1798040181;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
        b=XzlcrGY+DPw97MzB37f4JP3KVzJG33X/iZZlzaFALbhCeo3FiKG3EhS3rWMYjFz+EP
         a2w6CysKvNEGc+L0GC2yQFYhyoi3KMZgeDWG45Bjx4hqc5Sw5de6jr/s2vW0cqFr9hTL
         Q7l/RmBklTc1cIk9Uky9jGX/a7QsloCUOvjhYSSZ1X+/Fuw9arqwiJbjqUf04m0ecp/z
         h3dJ8lOef7HYaQ7BodZKPePYDnh/PtZIUq/X3ulEhFJONF7zb7lL/uMESs3wo8wouIUF
         9n5D27jXQpPXtVPDSPiwHHiseGHq6mRaHMd3lu7jh9PD68nDKt+dTi//oTEpZ/5Fn9Ce
         oTcQ==
X-Gm-Message-State: AB4q+uF25JMoq3GzoxKIdFdOwAo0cKiF/hdFCaQds4EU+F8QF6BGl80l
	tuLWB8x1GQByFynGtDBPqocuQl2ZhHK1WugVVWzMG+CL/sExVckiS5QGpRs7njugRkLBA4Lghpx
	bhxo5CUyB5Buiq2KgocVFKw5UTT8A8tg18g==
X-Gm-Gg: AZFdTZcm2kLL6TBCPrjRNz1K8eqKO7b8wZsvQi9Y7xpYXZOuw7HkgVcFUlnqikwDQgR
	u8O31TRGxi1xT+uZa2RfVg+EihxqN1Yuy+zgAOlSxKKbyu2Mb83UlsyzomDCqECH6dvfkxUmwyY
	eg/QBExQh/vuYUhEhNQwnpkoLewapfyOZOt1JOmLM0T4wzT9b7UAgKCdzWmE7gPrpvgWTF9xOn6
	0FxrbCahci/3h7V7RHs3hg346a8epJ4D6cx9amoZz2TRRQTudTTqMYxdxF790fd5gf3sidcCd1U
	wNvumt2lBhJEklCS0ZGsVQBqklJmfImeow89dM/oEZ2HE1fWYBQuH2ck9V0BAOlAFliTKvHWUqk
	zf/IBgHCNGWO9/WFlXeK2wlp4NhvICwyOlzXwKHZ18Fj9kf3rs99n+ZkSupl5FoDzGik8fb5ih/
	bIUQFATRvS2dAMP4XX580hP6FaFe/eCM2govVgJm2PRoXkWIuKf15/cuFdPZ3Lc4Ocasnur+8j7
	ZRWnw==
X-Received: by 2002:a05:690e:1915:b0:680:a818:5791 with SMTP id
 956f58d0204a3-680a81857e1mr808223d50.113.1797435380822; Wed, 16 Dec 2026
 07:36:20 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
 <CABBYNZKbzqm7T8foUdT6ZM5ct0edff6Kd-S+Cq3+ExugiP_wEg@mail.gmail.com> <TYCPR01MB120215FE27348986EDF7D8E4CA05E2@TYCPR01MB12021.jpnprd01.prod.outlook.com>
In-Reply-To: <TYCPR01MB120215FE27348986EDF7D8E4CA05E2@TYCPR01MB12021.jpnprd01.prod.outlook.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 16 Dec 2026 10:36:09 -0500
X-Gm-Features: Aa3M54rUJKaoy78TOWJRMO1VffPF9C1rchijykL4rUROCNzv9YqFPyMYzeCP00Y
Message-ID: <CABBYNZK9wN0PH7pA5Fb8wsE37HQX21jhbcOvK91sRC7dynVzqQ@mail.gmail.com>
Subject: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
To: liao ken <lparam@live.com>
Cc: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Liao,

On Wed, Dec 16, 2026 at 9:59=E2=80=AFAM liao ken <lparam@live.com> wrote:
>
> Hi,
>
> Thanks for the reply. To clarify, the HCI_CONN_ENCRYPT check was only a
> quick local workaround to confirm the regression on my hardware without
> reopening unauthenticated access -- I wasn't suggesting that encrypted
> vs. unencrypted links should have different MTUsig limits upstream.
>
> If the main concern is latency buildup / amplification from packing many
> commands into a single BR/EDR signaling packet, it may be worth noting
> that what Huawei FreeBuds 3 sends is a *single* command (one L2CAP Echo
> Request with a 64-byte payload, 68 bytes total), not multiple nested
> commands.
>
> Since 48 octets is the minimum MTUsig in the spec rather than a strict
> maximum, would it make more sense to bound the number of commands
> processed per signaling packet in the l2cap_sig_channel() loop (and/or
> raise L2CAP_SIG_MTU above 48, e.g., to 128 or 672)? That would directly
> prevent multi-command amplification on both encrypted and unencrypted
> links without breaking devices that send a single >48-byte Echo Request.

I guess there is no error code to notify the remote end that it can
only combine a certain number of commands; that would definitely be
better, which is why we limited it by MTU. But I think it wouldn't be
interoperable with devices that have no idea the new error exists so
we would probably have similar problems with devices that nest
multiple commands.

Btw, I have no idea why someone would send an Echo command, or why
that would cause a disconnection if it's rejected for the valid reason
of an unsupported MTU. As far as I can remember, no profile uses Echo
commands; it's more of a low-level testing command that we don't even
allow userspace to send as a client.

> I'm happy to test any patch you prefer on the FreeBuds 3 here.

Or perhaps contact them saying Echo commands shall not be used in productio=
n?

> Thanks!
>
> ________________________________________
> =E5=8F=91=E4=BB=B6=E4=BA=BA: Luiz Augusto von Dentz <luiz.dentz@gmail.com=
>
> =E5=8F=91=E9=80=81=E6=97=B6=E9=97=B4: 2026=E5=B9=B412=E6=9C=8815=E6=97=A5=
 21:58
> =E6=94=B6=E4=BB=B6=E4=BA=BA: liao ken
> =E6=8A=84=E9=80=81: linux-bluetooth@vger.kernel.org; regressions@lists.li=
nux.dev
> =E4=B8=BB=E9=A2=98: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) c=
heck breaks Huawei FreeBuds 3
>
> Hi,
>
> On Sun, Dec 13, 2026 at 12:49=E2=80=AFAM liao ken <lparam@live.com> wrote=
:
> >
> > Hi,
> >
> > After upgrading to a kernel containing the commit:
> >
> >   Bluetooth: L2CAP: reject BR/EDR signaling packets over MTUsig
> >
> > my Huawei FreeBuds 3 headphones can no longer stay connected and audio
> > playback is completely broken (endless connect/disconnect loop).
> >
> > Environment:
> > - OS: Ubuntu 24.04.5 LTS, BlueZ 5.72, PipeWire 1.0.5
> > - Adapter: Intel AX201 Bluetooth (8087:0026, ibt-1040-4150.sfi v60-48.2=
3)
> > - Last known good kernel: Ubuntu 6.8.0-142-generic (also 6.8.0-144-gene=
ric)
> > - Broken kernels: Ubuntu 6.8.0-146-generic, Ubuntu HWE 7.0.0-44-generic=
 (7.0.14)
> >
> > Symptoms & HCI/L2CAP trace:
> > Right after ACL authentication and encryption succeed (Encryption Chang=
e [v1]),
> > the Huawei FreeBuds 3 sends an L2CAP Echo Request on CID 0x0001 with L2=
CAP
> > length 68 bytes (command payload 64 bytes):
> >
> >   1. FreeBuds 3 -> Host:
> >      L2CAP Signaling Channel (0x0001), Length: 68
> >      Echo Request (0x08), Identifier: 0x81, Command Length: 64
> >
> >   2. Host -> FreeBuds 3:
> >      L2CAP Signaling Channel (0x0001), Length: 8
> >      Command Reject (0x01), Identifier: 0x81
> >      Reason: Signaling MTU exceeded (0x0001), Maximum Signalling MTU: 4=
8
> >
> >   3. ~230 ms later:
> >      HCI Disconnect Complete (0x05)
> >      Reason: Remote User Terminated Connection (0x13)
>
> Device seems unable to process that the MTU is 48 even though we
> inform it when rejecting. This might be because it doesn't understand
> Reason 0x01 or something. We could raise the MTU to match 68 octets,
> but other devices might require even higher MTUs.
>
> > In bluetoothd logs, A2DP/AVCTP/HFP all fail with:
> >   profiles/audio/a2dp.c:connect_cb() HUP or ERR on socket: Connection r=
eset by peer (104)
> >   profiles/audio/avctp.c:avctp_connect_cb() HUP or ERR on socket: Conne=
ction reset by peer (104)
> >
> > Verification:
> > I rebuilt bluetooth.ko for 7.0.0-44-generic with the following one-line
> > workaround in net/bluetooth/l2cap_core.c (l2cap_sig_channel):
> >
> > -       if (skb->len > L2CAP_SIG_MTU) {
> > +       if (skb->len > L2CAP_SIG_MTU &&
> > +           !test_bit(HCI_CONN_ENCRYPT, &hcon->flags)) {
>
> Ok, so the reasoning for this change is that if the device is paired,
> we can trust it won't nest commands? Afaik, the original problem that
> the commit "Bluetooth: L2CAP: reject BR/EDR signaling packets over
> MTUsig" tried to fix was the latency buildup from processing multiple
> commands in a single command, which is allowed in BR/EDR. Therefore, a
> bigger MTU allows more commands to be nested. Is this suggesting
> different MTUs for encrypted versus unencrypted links?
>
> > With this change, FreeBuds 3 connects immediately and A2DP audio works
> > stably again, while unencrypted/unauthenticated oversized signaling
> > packets are still rejected.
> >
> > Would it make sense upstream to either restrict the 48-byte MTUsig chec=
k
> > to unencrypted links, or raise the accepted BR/EDR signaling MTU above
> > the 48-byte minimum so existing devices like Huawei FreeBuds 3 do not
> > regress?
> >
> > #regzbot introduced: Bluetooth: L2CAP: reject BR/EDR signaling packets =
over MTUsig
> >
> > Thanks!
>
>
>
> --
> Luiz Augusto von Dentz



--=20
Luiz Augusto von Dentz
