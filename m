Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743219;
	b=O8IW7v1EFPxVfm/CzP169A3oMTL4/qdAZOmwM3A/5S/zqq8rTlDAnFHaqcDAeEVw0FPB
	 qcVJrEFCLRHsX9I23v3TmQ1sHelznUPp9dBRR5j+9bkewKLqCGErUkXWnv4PEoVwqKtHP
	 EKfoagbllrfJTXcF/t4fmERFKvPq5CEQSPiroYqA8ezN9f5o62WR5m/DVLk9VsDGomL13
	 IAJ1ALQFbMoE7RbuNXL0tLRQzbitis+LL5OHNlsRvMpGN8CFGDD2O4knqchQ23yEks5lD
	 douY2255LWjJFxBjQXYcixj2gO2eo3aUYZvkyptm7mPE6SvVizZTbUDyB7TMICCie0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
	b=fL8J0noa8XE3bN7/sBBiN5vjIhSGSCTfDoNuTvJyHVU9/ZO/fqx06OTCOTxq1S6XnX06
	 5KJvhVmABdSX5kBgQyHqzPyXZNnmXPRx4TAzLPMJzJrVeU+NQHQ7/ZeDwax3XGhTNvF8m
	 oLrJkKIRLpE7duc+aT5KI+Uh32jy0bSHISKIjg7uArdk4CQWkhS0HS1kLhmjtNiU4mgfs
	 3QvViSFua5ZO+JhdML/sQzJD/U50zbmzXiEpvTjXud3nEs/Zg5ktPK9QXdJ2NWdWuR6jx
	 kwBvwDFW/ACR9GlwWvNeNIsQqDO21236BwO4CBubYMrBAiRnPtnoodHaWTXgD9ppo/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzinXi2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A0E606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A0E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzinXi2E
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b2d14968c9so41672637b3.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 07:20:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743218; cv=none;
        d=google.com; s=arc-20260327;
        b=sJ2Gd2XOjWuXN6HRpxGTDwcvbTg1bEQ1+Y21DI6vyKTO7RIq0W3e9JQj6OwDGNFrJp
         BY43B/470ylcDum8btxwtqaae89HW+7Bx9aMykQNvAX4ws51VgNRtC7PD9hTFsledmlt
         uI+iTM7/Si5HJDLS2bp6fju2RM8oYhdrsck6SrYaIM/0B1zn0/vYsuN8imXCuwz5Y/+L
         c87rZsZcEUlV+lJGhYokkvFWN/7SKfqAoLjfJATEf7Xqv2uGEDaSPv09j1ZqWldnSakz
         +xe5XmdmtR8C5mC3lQoR/M3IC0cifIxBgfyYxF8aTCq04mQHK84ERHkr/HVBLSlkwZnU
         znfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
        fh=1YHUHm/lGgsgiTsijD9ZAFpo3NLOr0VhXAP9/H1+CeY=;
        b=r/+L+2AmnlgJlqJuJ58BWCUH1/Ge/cMfI2Fz7v8gx+DDlkVHLnaSGq6Mhb3b3/hAqH
         VfGhJMm8vuHlfGd29KJqKHjQ1er5L82jZgx6UX9gbnitExbyzIiStchzKXUH9eWGpX7D
         uRy9by2W3c+Tze739rFRaHVUnSUo7mFzyOthfJjBC85Z28dW9Qn510hGmwF50KynZNZZ
         5azVRluywRsZ0YQ0l4zpPRPXu4gz+0wLDx1TOKthdWB3jZqqT2r99PoS9r027UViPeBw
         Yb/agMnOMxobAEXkRJQ6X0DIuGjs/21Wu0HPmcyDxLPOBHgFy3ScaMzj1gQ3QEXSNBPf
         4xrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743218; x=1797348018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
        b=ZzinXi2EYIbupAggaYh6XCvaL/zz2U5j24YVSQDAMDvNTL5dVF/gtuXpwPJlqHewm/
         4cWgqtZSEhHDXSzc4tdFKqj+68Jk5p7U3MvblSMZxSs7jdbAT6RKet5pmMuLmJXwkIB3
         +9RkkP8TS3v6gp58YG+pC4ftD5NO2v079Y+2YPCcqywTy7GNPUfXQqlseC7zat8WiIW+
         hDZ15rKBJYIVl3XFh2oJGIZaF9+jznscLGDTK9tc/3BJ+lZrNm2Pou+q3TLWaSuF5Z8l
         arnzsXDh68UzUPM8UiyxYyeuFCGlNI+tATtcTToqyGBpFZJUkXMgOjmR0jNol7d+E2uR
         Laww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743218; x=1797348018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gggdywcHXlc4zcNR0ROzQI8vgb57ZIkEYjl3ALZb5R4=;
        b=lVxddEtxgBl12qXeHKWESdjW/Rlqk0a4xuxs1WsgTQ+eRTI2SOos6MygxXtBS6q99n
         sQZWPziyE48MAjsyg3jqaUp2XHjDKPJpdqsUlBTEINnmppnr3LoDfWf/Gyr57zp4hk2M
         J5p2EFgBoOOWYfkv2o1YdTXolGe4IzQGp7RfK0zP+D1YDIqNDY9VfL8pjw3nudqxxwf/
         8I7azQtZJ0mMQBpC5UxY65iP9PGIiaI9Ol2DLq9LhZ9eh3breNotcujjbJrvVIj4B+tI
         kosuaFkG/ZWBxJQnUBdfXa5A19LgGbHQOegQbCyk88dKQzWrGpm34EN7gBXBeCEVmw0s
         QbtQ==
X-Forwarded-Encrypted: i=1; AL+hErFUYFZ5fa3jcLaIX2AUWs5xtS9+S2ZM49hqp/0SzhQWH5bMh52YNiTjgSZIPvggLxn1q8B6epnM2FgQUJNVeeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA6lF/sMMUuJEHZz74QWOszrkFL1CY6YRdw3OfP739Ns1K5FrR
	ui8BmLEN0AeD/ICH1C8ykPK5n90AqH4Vx3C6TURRZlMSrYfehsMKwhH+JLT/sHE6GZ15E8DLdXK
	6YDxW1L42wwIifJqIM2Rxv6lZzYEee6g=
X-Gm-Gg: AZFdTZdEgW/XLAKB4dfdsjn6hkLKTtpTiGoHrmu7mHatV+S0hSVOo4d5Y3mMmby9r8T
	OQD8ojbVf+gJV3VhdnS6TA0IDA2r4XrvXx/pv7rLy6ck7MRjJcguQiAx3I8P2wP8MyFq/aTPg+9
	gq0hINA+y3NXEDP5xX2+RXBxmkxmQT2mKbQ/CwUhddl1S6EuNlUYXQtxWfZz+/yJaMNYk0yb6Di
	7N9ksj7ZO2fYaPayZi5iHqLL2nePhRjlAT4ur/rLSsADd5mfwLuYYXeXi8H6KeZdkwp+MEK8axj
	63i2NWy4esuVGHwRZb8ORXNiBZVgmHgCVb+7NS8DTgNT66rMModCFCbWKD32tI32Fm9GXlyDrnS
	eof4G0dT7LmuGdLF8qCtMZXtANaPpOB0NtpLhNrlxs3HnddOz1VY792vtVSkw1kylUagyPwTkFq
	SAhWiKsmDbgjpeWfssU3gmvWpZF7JKeDPiaa44lZfK/V1hhZTVkGRevoJK
X-Received: by 2002:a05:690c:45c9:b0:8b5:db71:501a with SMTP id
 00721157ae682-8b659dacdddmr52166927b3.1.1796743217831; Tue, 08 Dec 2026
 07:20:17 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195347.2245531-1-luiz.dentz@gmail.com> <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
In-Reply-To: <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 10:20:05 -0500
X-Gm-Features: Aa3M54pslR97NTH7p4Uw7mX9eyVikyZZHxiEWJb9W39Z0CXafz8gMs75vYNHT3E
Message-ID: <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Tue, Dec 8, 2026 at 3:33=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wrot=
e:
>
> On 12/7/26 20:53, Luiz Augusto von Dentz wrote:
> > The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d96=
0a96:
> >
> >    Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_acc=
ess() (2026-11-20 10:57:23 -0500)
>
> It looks like there is something off? I already pulled 2026-11-30:

I guess this is just because I didn't update my local reference to
net/main, but you can see below it is not included again in the list
of changes.

> https://lore.kernel.org/netdev/179616300850.1032040.11187506973336952408.=
git-patchwork-notify@kernel.org/
>
> but it's included here. I guess git pull will handle that just fine,
> but sounds a bit strange?
>
> Also this is quite large for rc7, is there anything that could be
> postponed to net-next? i.e. lowpan issues present from day 1 and
> triggered at device removal time could be candidates for that.

Yeah, well I included every patch with a Fixes tag. We could drop some
or skip them and include them in the net-next branch, which I should
be sending next.

> Finally 'Assisted-by' tags are not required anymore and should be
> actually be stripped. Definitely not a blocker, to be considered
> only if this is going to be slimmed down.

Well I didn't bother removing them, so the question is: shall we
reject them on the basis that 'Assisted-by' is no longer used? I
believe that can be useful because I can adjust my response depending
on whether the user is using AI tools or not. For example, I can
decide whether to explain Sashiko's findings or just paste the Sashiko
link without further explanation if the user is using AI tools.

> Thanks,
>
> Paolo



--=20
Luiz Augusto von Dentz
