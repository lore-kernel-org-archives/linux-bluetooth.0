Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844407;
	b=QWEQOQZErlC7KB6hBDVvgpbUve0grcVSR1m7AJsW7lTnpIjed7/InnmOxOzgiG22e517
	 K3ZvEGITtVdCBM4rl5F1El/yRHapE7VTGlvVpLFUcwbSAyMQio24MoI81qzVtk3p3Gwa3
	 acyasfP8d4Ii0RxWHrA57f7SdUnaNT9HhGWxgFFJvPq5SdQy7Tz6e35uRarbvKvDxjL3n
	 QbwVBB6lC4bUGxpbynumYVTUvrRk5QzkrxrAuzvG4f3TioIcz16GNNlcPzAYyHWazUrHY
	 p2GpvuDV+rv8MRf4QNG4dycMvwgUa36aBqtj9AoI2oLYKjBmg6bje434bu5QPAij+pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1p/58tGxN/CYr15ryPBxzi2l1sBWLIvUisZpajFBR1k=;
	b=EdmZK0ZPfAjzAq7161NGf9OPV3IvOkTlWixqnykdlIT9kQdC0IRNv06OdiZ3rdNOMsVN
	 RCW3pkWOMjReBOnq0U97jaxfdgfneREeTNCLc37ywqkApKBcEoRJtiiJbF0kzbWua/JOL
	 Hw24ZV50e8LGvz/q9oKbQ89suH7XWp/bklZEqgjd+T4PJT6Pkhf7H+D8NTS6KReC64pT7
	 afAEJJ3aQo1/LaEZSVqfr7g98a2HJVe/+TyNBr4J9ieolTRgeAmvUMpAViWSJDBdFAlLj
	 CuXviyWOFLHPj25zLEb8lieSkszx9sRPHzeOwi2+MxnxStwd6T2ytjeYruWx0V6Bo7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfBNydo7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DD1606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3DD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfBNydo7
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4fb5d96b3so2945737b3.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:26:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796844406; cv=none;
        d=google.com; s=arc-20260327;
        b=nyXv96gQnfDsbZ7D8SDXaL1IpHt7aJ0IdR3fjI1kIjtGCx/nH9LtrK/JeFDz1hvL42
         WfXBbeE6oY6I7oqVESfK0hhZ6VUWPk+hRZouF+cJuUEY5Fz4JUEQOVy5HCSmAK7/clxL
         x3ECJotnK2WsXs3ciC41euUi2OD0wCUOHQrhPIoYtgeHDOHDmSuFDWxxerZ4Qivtdko7
         yg1ltGYStN/lFBsaPaPky1NQRFivaNgutnpHVE06FiYeJkPBS7ljX8zNWJxvydEOeNtx
         ThX/ID8WWVD/1r9vi3oZJVDKawFzhIqGOAfRUeCPvh/EqYHdk4QNW8wGIDNiCKGyZiWg
         F3Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1p/58tGxN/CYr15ryPBxzi2l1sBWLIvUisZpajFBR1k=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=jF8xqgkDeEhS9ZUMKAkl68lAPt0AHO1e9XXP6qXrmH3R9RCtMipHlLBPuzP+UMb73v
         CYAsamdjoyGhtK+yTP2t2FdpMv0GbPpvOFc0EBs06DTnanj9RTelMPVbSyA8erOXGYqu
         yxuYEO/ecmz1aQsrOGf34iRGOMOn1Xg3Su1cZjVCbBp6GsykUyW9gajODfMmMdzdkCWE
         4l/wsrgP2mxO7sR/5EtbTXRQcHaEUUyqHxOLkot/SyR3nxagdlbctZVujWL+3aRnEw3F
         E7+l+nKcyvmeAXlNlKL5lFFoT9NHWJAt0ZRlD2syM8Se5ynqOwkpzDzd/jCreXthY/32
         jYuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844406; x=1797449206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1p/58tGxN/CYr15ryPBxzi2l1sBWLIvUisZpajFBR1k=;
        b=BfBNydo7e6TGQnSoj5hgWsPXyh8tay3r7dGv9OyTbvwvxp7En58q0h+7sN7ax1wn5J
         q0hSdDLVi3MmZV2jIlfA5LIF6+7cY0JlSqz8UzMpubsE6F/jUs5wrRF1nQUMQjgi4pqf
         LwYOTUL/97eNg4T6iDcHYuXzNIltISNKammuExIv0B0rs3OnZPo8FW6Rw3Rl9KHF3NYh
         GsLRvGlqxrmJDpQwu1z30xL/FB7ngqkxdPiqIz3p9nzVsfjBoBnhl9DjIHcoKbUio6W4
         bozFy6L3JbLPAgTookEpdM5N0gv6xXYgzrwQODHX0Q2ZIv85h9snhlfNL6+wRnWY6SF1
         Nk9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844406; x=1797449206;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1p/58tGxN/CYr15ryPBxzi2l1sBWLIvUisZpajFBR1k=;
        b=SH2mnHjQi0Ayh5ECLjUcLylCC6ArepK54ueTZG0S7Chtp9fQDYwHcSOxjNxb1cE5Wz
         Cd94DbRIju88WtbScw7hsHOY1fjZ1tIuD+gwl+xRaHa41T6CL0wSmhsPn735ZmozWslW
         kn9J20Ti/kHdlmYLJ5Mvtu5eWw7wMQEMFj9QqTQOyJfZtASTvokczjN/crSaK6CT07w5
         1XtCS3n1lggt0TGNkqS/72z+FLOZgqHY0GGXmo+jdzIrVQsy4RABl+WLryHOR7hGbrG4
         ApUpohR2cwUhzWQ7tZa/tcsJv84lNICjyWwwrv0LR0aJE8KPk/VzvmBVbjSDgCAXf0sU
         /sCQ==
X-Gm-Message-State: APuU4Z8sRzmQtRw+Rh5xLAOCSKrrsoseeMxsqdicvz85ge//5FPRqxxT
	N7ZCRHgSb4j5Gg/UnwDwrPYakJCivA71UsI8wdXYdcqZh04EOSxd4dKDHAZTWZVZPimtlcb5wpF
	CRTh1XNTb1upkiwgrp58uCwxqGttUaYFD1hBEqCE=
X-Gm-Gg: AZFdTZe3YqE2I8mDTrzE/1p0tdqQbkdYiI6JJt9CQYPwXEe2VRJnGEuZ3/TCo1EDSf8
	r2n80FTttImXQ4sx5aenNd24SirhSv/HXqucaxOLZiZyiKO5Vs5vKJCvCJOY2w6JjxaLnimYaOi
	MnkwpggsgcCyBD7flkm2mP/5ElR8psg1qKcH3Cd4X8FxXgRiYbX2r/KjIvAeY+P7rHcatJ1Mi1O
	f0gZoVjAIrw493w3W5NKS9hjCrvOpPpxxn/o+wnv5EfFUeS5QWhKIYrYFgNiyaDS/cKgohyy+cR
	LcqOK1t0cChxu3zLOUyxYBPo+XKYAdzSAFjwLQZcai1vCkb/s9lW6+zZtHgjgAByESgTP63bhDd
	cBPWIdG4Tp+V3bV4zh852aYlwQbceXeVTA584EjkP0r5oB2+5NCW4s9iCyeEu6NlLtkRa+M25et
	9/aIwLYLHI961DgcerWcZoD+PJLvzFIT1Rymi3xAKSaazAJVmDQgKdTvyhZgE=
X-Received: by 2002:a05:690c:3482:b0:8ae:b617:712d with SMTP id
 00721157ae682-8b7485b1d80mr2795567b3.13.1796844405744; Wed, 09 Dec 2026
 11:26:45 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124092833.1191053-1-simon.mikuda@streamunlimited.com> <6b19a31d.051c5103.75718.b311@mx.google.com>
In-Reply-To: <6b19a31d.051c5103.75718.b311@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 9 Dec 2026 14:26:33 -0500
X-Gm-Features: Aa3M54reK4cJsT200zORxH4aKGncFZIm1yw8EE45Pve_BKA-QHOVF4K65Y9Kk6M
Message-ID: <CABBYNZLsqpHi7JansQy7mHCLLQPzYtuoO9hOZytQhOfkzVAydg@mail.gmail.com>
Subject: Re: [BlueZ,v3,01/10] avrcp: Fix not checking browsing PDU parameter length
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Dec 9, 2026 at 1:51=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is an automated email and please do not reply to this email.
>
> Dear Submitter,
>
> This series was picked up by the CI more than 2 weeks ago and the pull
> request created for it is still open, which means the series was never
> applied to the tree.
>
>    Series:       [BlueZ,v3,01/10] avrcp: Fix not checking browsing PDU pa=
rameter length
>    Pull Request: https://github.com/bluez/bluez/pull/2895
>    Created:      2026-11-24 10:37:51+00:00
>
> The pull request has been closed and no further action is taken on this
> series.
>
> If the change should still be considered, it must be resent to the Linux
> Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
> picked up again.
>
> ---
> Regards,
> Linux Bluetooth

Looks like this was left behind, there are copilots issues to be
addressed though:

https://github.com/bluez/bluez/pull/2895#pullrequestreview-6042219973

--=20
Luiz Augusto von Dentz
