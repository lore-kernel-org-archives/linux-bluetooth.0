Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914641;
	b=SePeSdRhUnnp6chm4vashdl5334tzzUqFoot2YEhQckarJkf36w3zshOCNGacHaA/K2Y
	 TDiblIw3/CdBAdjeKaPPjgXKQeCXbRM3YAkpP6o2lYPUHMpy0EpHBamW6EVuq13J0f/pj
	 3B/beuZHmeT0E67ZLMRJzjHgzdGQxU5IsHE2cA71PQHcKKHWMh3sjH1hX65gUxV44JfEQ
	 PbOjftij0sVOwp+ZWVKhhfQsQdMA4Nf9ZV52nSdV8V39PMM4O+58OH1bfAuDD6yfLxAfw
	 e2HAXs7MdKOdEUxeka55K+M0+AfIb1EAw6CblpEDZKLINk8XvqLro6vVSjWtNDyPLkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
	b=g/ufEhbOTYa1X4wmgkZ5MPpqYACk55Q3w6DotCoPootp2114QfGZ8pdEbrEwJSX5aid2
	 xdms//Co01n5ntbNX3aH4B8NVlR0c1qxwD+ueakcsikH6y7464VhLfNd+YDM2RkIT4BeW
	 bgMrUg1SuYThyeVxjTx/3K8ZfhnfLYRZlRY7QQnJtx25ysYfYsbsCabqybz3/muHSPLXT
	 jeJjTllEsbW4gKMG8c9eQwqpKFcXU8QIGgg1yr/xgtkmmUpnIzvSWOsAt14bAtK4pzXLg
	 o/9L95VtdyccKUtNKMjiVfblxHnt5LI/vvQ4fdZKLG7+Cx6FjaQ+TbQFwC1+a/brpXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRRrn+sy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C057606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C057606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRRrn+sy
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b10d24345dso19306567b3.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914639; cv=none;
        d=google.com; s=arc-20260327;
        b=kZlzO0QuYmxvuyNTUXRlC89NOXgwC9IY7MijN4XT4t86bqmd1znY9oTFnqJKeMhpP2
         StxSOErvPY0lalpg5Zw5n/EskrQvMF18golNEFZLbvsze4t2ybWysUa/z8w8SqRDtcM7
         9MnRimitwP0X9v71RoBWPyvFkrCKVrfgbv1mxj/Iw3mwjbZHJcBE300STLn4dDZva07R
         uTdNMR8COPrzIuIP7KQKUmRm3qzeTPWZfueBxIIK0HhnyHRTNA0F4+nlS9gcPO9mYwuD
         JQArXtnb3TsDFUkenksPPk0zoJ+FwxdDNtqP4a8bDp/pp4EJ5Ett4QAbwskn79x5xR37
         uOaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
        fh=hnx2wFPsJm43TxkHfey8hiX1DTiySgQBP5oiei5shYs=;
        b=jFmxcHykNltdzbqo7Cf/6gi2VFYynyhQ5Zz+Y4zkLPeKhTfg/FdlNQg5qEn2J+e+RA
         6hB9n59vzM7+8Hm8HubWEeWgPrc69iKjNVDDaTA7BDDnXwzRM/+KePDgMhusJ8YKuuPD
         SDmHk/PNRSIOzABvqx9kCtwehnOL6pOpYtW77r7qqY6rpt7camltKUVeLxsPqg4LbXjA
         RYnhB6RePvoRLvqJSPUI87CND5i2KUgxDW9rTN4tJBAyHQ5LP3HGp9u6QB9+MgOG3SEs
         5iCPiFOsiHxZOd+MTuCEingQWQreDw0Qi+o/azv12WSAs5sxJjSY93kEHO/eCAHEVXgZ
         DvVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914639; x=1797519439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
        b=rRRrn+syebCpdBualk8i4Dq1P4ZNhrJ8AOll2Ryfq8eUoWsrg2kjxHMcsrmgS5sH7c
         mHWtJiQRad7MFh3u+Pg/IXm0nD0GlHzW/BZKFYscVsCfchVWkyhaKiTJ9zx+7gDOFQGO
         sSP0cTtLn0V4B+M54vf28GUD1JxHQygjw5Uv2O3b6i5Dzwp56UyuF/qpIm/2/9G9sGbc
         +9bJbpvkIlDNW39F+3SFPna8NTQQozBg4KMuBfFacFZPxREFpjrsqgpZYiD9E7LO6Bk/
         +WF3v4kPSzWv/j0okmazQoIv+QHIWa0Y7IyEWX2M+2mvto77PzzueL7bt9zmM835sr1d
         A//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914639; x=1797519439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
        b=UNfusqiHZjNcZ67Kz+RnQG0ZmjA1mbatYjvHnDm0iueAGHKrHf59jLprzV4bb4aSw4
         6S6vtPvqW2EFPQGaJd8h9mb/kCe5fah7Z7mspRjcT429u8XagP4KtmCvk/PWHl++DLBp
         79H1XdGDdW+0Uf3XXzlHsQjc98dDgPseNBM0G3+YEHszn9OeGDgBtXTwOm+vJbM5Nuuf
         7CmQHcjtLWD1C1meJbp2SGUtPTAy1MhTU02DaZqFldSRVx2mCBq8E1ugHLmAdiODndxd
         QZXQvTcNFxaLL0Fd0JyvNb1pkhzH1fXq96KJE1uMuF6idJVhESv4TMM9uERF0XONjuaH
         Spig==
X-Forwarded-Encrypted: i=1; AL+hErEEB/Av80eYz3J3eS3Uib2deULIiHj1qJ+65EEHBCHEtSfeECRu96CbyWaJBX5XuPCqf2B276n89GSDMnpO6aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aUTmKm/gJEmYCauwY5+Q6EiRNJA4cqKtsfUVk9U7nNxuiKwOm
	njUjGaQjKHEtePzoS2slIcq/VfcNBPvZwPG259dhWJ8XoLQn5CzDutcu85Kur0mGmt/kGHDjOVi
	Tt1XYTvr+Ro+WnKGE/ZerI9n6kSQ3QF4=
X-Gm-Gg: AZFdTZeMfRs5/oVlW2IvkfppLaUsMCrI0AYIld6alTCyX+xRsFvWk9yKym7TWi3IJTX
	zC+YWdkSX0yQIIbezi3XxUQqOH/ODzEIrz5wNlpFVvi7szbZ+wi7VeEWr19DUhON04lCEWJWQ4O
	2Gq+NZKWoarP40GHmM7XJxiOy0aT7gYvaqvU6htPz/yT/ZKybdWx8OHpFVq5QcvHW6y6q4lrbNS
	6rg8QrTdwjGSNezwRCGeWd/xZnInzLUpdRj4pF6sm/De2ox8AJ3kO+cZt1kvV2ArrUmVTw/lsaV
	O0nLZvOneWUR/aXRKMxl1nEfCt0VOMH5aSZnIZwZwIyAO20wNxwtZgn4d+lZ6hLH7m1GRr9jHJt
	MhMC3h6r1qPIkHC8S+G51suW8RJcBRVjpFQBAHfbaSkgwwrfhZ91Fp54ZQ0OEXPUQyUMz0wTB27
	UQQBC7JSAh4roAFndbHQ0/Dm6uEIX3Yof4v5RIfNFFOVAv98eZVqTb8d+H2ic=
X-Received: by 2002:a05:690c:6989:b0:8b4:dc5f:a85a with SMTP id
 00721157ae682-8b735b2f0d1mr32015607b3.63.1796914639500; Thu, 10 Dec 2026
 06:57:19 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
 <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com> <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
 <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com> <bde750ac-a8cf-452f-9b20-7c918b3f6b90@redhat.com>
In-Reply-To: <bde750ac-a8cf-452f-9b20-7c918b3f6b90@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 09:57:08 -0500
X-Gm-Features: Aa3M54r-f5CgkTVdpFAvdZelet2OtFhWcYFu8FG2r7r0FEoUd05T-HzrgAG3YbI
Message-ID: <CABBYNZKCE-11D+4AN_2pC+e5izXV-vegWY4gPbfE+CoLd3_0xw@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 10, 2026 at 6:32=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/9/26 08:51, Paolo Abeni wrote:
> > On 12/8/26 16:20, Luiz Augusto von Dentz wrote:
> >> On Tue, Dec 8, 2026 at 3:33=E2=80=AFAM Paolo Abeni <pabeni@redhat.com>=
 wrote:
> >>> Also this is quite large for rc7, is there anything that could be
> >>> postponed to net-next? i.e. lowpan issues present from day 1 and
> >>> triggered at device removal time could be candidates for that.
> >>
> >> Yeah, well I included every patch with a Fixes tag. We could drop some
> >> or skip them and include them in the net-next branch, which I should
> >> be sending next.
> >
> > I think it would be helpful it you could. If you can do that soon we
> > should still be able to hit tomorrow net PR.
>
> I see you moved some fixes into:
>
> https://lore.kernel.org/netdev/20261207195347.2245531-1-luiz.dentz@gmail.=
com/
>
> I guess a new iteration of this one is needed, right?

No, the for-net-next set contains everything, including these fixes.

> Thanks,
>
> Paolo
>
>
>


--=20
Luiz Augusto von Dentz
