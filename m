Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140340;
	b=OTJXj6iwwIZEvoH4HIFAO1pv3opnY3pPtRPgggJqIl+U6o+ci1nBHwM9OpUv/Yy03KmF
	 u2wCv6yN9Oe+wO/bcyN8SoP56+rk1qtNbG6Nxtun0X04WZiMKBCCQI1k6SCw7RitkRCEt
	 /enrhZD0uM/jdfWpdxiMGqsirPScYeCwbJMH5/slWQjBhz3QrFZElUdhVQmAKErIJjIZ8
	 OeOeGHxonK4uopwKX7cvkb9Czxe2+razrK7gZrDHTP9jCerfi7v/5mVd1pXJoh2vHo5E2
	 +HGN1COKqxM654R6+WBJSl2I9/2Z0qE0DDALYOBhMCh8yWKm82Nb6uHXHegeoq+Qehg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aWYNOODVlbexllguL+o2xy/XlrrzWC7zdgw5zVVEYRc=;
	b=L9WnlhVEJ0DxxzMt+le2OQFioqKb8K/h1x9ctjUn67UjVKfCgVFG2kifdHxfvdproGQv
	 e+yxcPgkFZzqN0dAuaDzWvEdhFe1MwbqLQ+8RxTEZNRk8GUWRKrD00TPfWPxEPIadKUvH
	 CeCUhLfmaoirB8lA9EF+9opgBacRtXroXeEgCwJHEHDL6gVDPCV8uJf9hSFdiUunRJRba
	 0vStlu7SVaxrpVhQ8uZByp/L6ktSLzfT3B2P/dC+L8WfGuNtoWGYJmuibCqD4JFX20oo3
	 9MekYOXjd2Qq4ynunmKOFJ3cn7DKb1iFgfxfBggM4c3Oe/G4osOFk/AHIS4FjyFCgHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PyN2UIi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BD7606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PyN2UIi
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-677d35fd1d2so12395994d50.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:52:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140339; cv=none;
        d=google.com; s=arc-20260327;
        b=jlqgodQehfh4R9PLmZznESr4HkSOoCJzPf0N7D6DXn87ZoIC2tjUwCr1fHc8PvY6ns
         MkDPYk0gruBefgB8uD2X0Z9eRQAAJyhsEDxwLJcHGqoZbYc25WHpL8T8p7PeO9cMBMs5
         jZYoXp1K65Z4txhxlXHLj+MEQufUa9LtuEeGlD1aGxL1oE+8VRaTT10K6Tl88O3111/d
         2c+yRIgV8Ww/anP8uVfEEt7e8kp2AdCQAUqYpjoGpIqi/L0n1uJ43tcoeSImHmDCPiD+
         YbmXDSp25gkybSF/ne9ECmQK9q6eUWKGf/cEOjf3dl/3Yvg5uU7yFu6xjnQQKNE1DFse
         +SrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aWYNOODVlbexllguL+o2xy/XlrrzWC7zdgw5zVVEYRc=;
        fh=6Ejz2qDC1kzAz/SGTrdN+HkwL3203PQPsV+Bv5fThMU=;
        b=aEr9NjWDfrwvcR2eJGPLstvStqWU1xeGXj9PouRktxEssx0ZNBZh0KzHblCExF8fIA
         IQsvhnDaWkI4tRsLjqiNL2E4IAJVUblN8NQUT/NSX4YiL5ALt7HQy3QaY2ZCKilRwjgT
         SqkIe1e5V6TbmYvE9JR0PEEckhUiQ/unkYs4rM0LK3Ci13H74br1Jle6oaodhtMLbJhE
         wkwLpL7wLZ+yB8l5kxOFmYLtKDAfC3YwxxiZrejOoZdOnizl6jzItVtPsgL0hEiqe4Pn
         gV3aoysbcvFJ0Bq4qlv+nSsiWg/7ERGaxeCVqamQarWtfo3wM3Ijo/w65AJWDrtmo+E7
         bJNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140339; x=1796745139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWYNOODVlbexllguL+o2xy/XlrrzWC7zdgw5zVVEYRc=;
        b=0PyN2UIiEeVu/PjOkEUvy08+XYYzM4g7H82P3b2pYTwo0gQ+RnN0ZyIr/9WxppCYeD
         oLo+cT0z5RvZYfwKTg1U+cA0uoPmhpFPJF28qjBPKLsv5ErWhzszj0p5cTtVEwBcpKCZ
         QIXxe7wLGq3GR2YqBWJZJZGxj4nPNQMV63J3XBv0Op++aYfkJMwsxFoQ68+7Pk5j3jxF
         oWEBxoTztdIMPiNUqPcrY3m+gKcJWy0cvhJNzH/UQokZ35ijFMvZiS5cr95hCeXIIFjz
         MEzICOZtlLqkWJ8guwkNHlUpYLREOszvrqN9nlnElVtz3gFEuyMeyRoMlGwgVFRkSMeY
         iYKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140339; x=1796745139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWYNOODVlbexllguL+o2xy/XlrrzWC7zdgw5zVVEYRc=;
        b=ISkcXE93gwR36d0zxQc1/fkihFsFWt6ycnQ48l44WCd6d1yaRLetpx+ouKW20BBLym
         fm3bRoGeJfmjHuIo4TqehUposSCG4sUEvM4Ym7foBQPQC2xDPAzkq3KU7k/NrJ9Fa92u
         xOW/QPLMLp4FzgEzBw+HdQKUT+gMBG+4yKhJs3zXxPgZW+e5lVKVf+eOHN4IIzCBBxpe
         2J5E69BqxUM1qinJ+CXoXakCiLLmMqHp+ILAktDpqo42CJjz0cRagbsa5gVbQpGLXFwp
         JtaJvuCS3BGsgurxRyKsZxmPCj+ilgSWZRJoIUFPHZa7vzMfElEP8ZbY826y2rWIgr5E
         Hlaw==
X-Gm-Message-State: APuU4Z8xMN/nngUEVUctaE44MUjtRsxbMz9+ZayagZecfI8qe26b4OHZ
	wXbb6Uwc7rekXQAH0CH5P5lRfNFWCmrRxmriM2SKQ6zRLfaMBNrV7Wap7QIcm7orl+7k7aq96bM
	qEfIx7udylBpkFcvGxya5wTZt9QnODKbVIGuGeME/pw==
X-Gm-Gg: AZFdTZdLVG7BV0f8+oPtqe66IRqEibf1DWR+y20PW7Um4cJyMd1biAzFFZwpulR7JLn
	UHb2LyTXUu7OSRyJK4InX9O2KwTbLSTYHr22BjFkKsrVvxZRA3jh9dmdTb0F76BYVNu4hYa6Wsp
	CQOHhPpigcpVhU7T9ksIBo1W7vpq70GTuGpKMz3tTyhza/G37jDguP07+ojRkXmim66DKVaRwxZ
	UZ515WMznTax1LXvAliZn2HuCk/R3vu2NPW+eSHaZKmAh+IGqq8R/0jTIIGjUWFgiIFuDmQOo/C
	2DVqhesay7Bh9R4QObvFwFlZMmZhUUUNNG4ByVCbJBFrObXg/iCdGs3GelqIm+DuYhJrGpcSAPS
	HXJndGH9LJ3dvgKYrZM4OMoZdtiCKsGyEUhWeL0z5avXDpKZn74cA6Z4BchQ41QE33vlO2bqxQJ
	IHOlLqanNrVMbuYr7DRSWNnT7hVMEGXyXLwpjYvQF8eSG0ittMprqtbkBHL1U=
X-Received: by 2002:a05:690e:d5b:b0:67d:a31c:4fb with SMTP id
 956f58d0204a3-67df44234e4mr12147054d50.18.1796140339188; Tue, 01 Dec 2026
 07:52:19 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130091052.383139-2-frederic.danis@collabora.com> <6b0d5389.27a8fa0c.38cf87.953c@mx.google.com>
In-Reply-To: <6b0d5389.27a8fa0c.38cf87.953c@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 10:52:07 -0500
X-Gm-Features: Aa3M54qD6hvd9A7LYpbTEqR1HyJK4sfwsBMtBlu6VwGNgy_l2vulua2gzG4SN_g
Message-ID: <CABBYNZLFJSd6P-n__vuZ=Xoi=gY+h0xaJraN8+1BDHX4B5FEaw@mail.gmail.com>
Subject: Re: monitor: Add an OBEX protocol decoder to btmon
To: linux-bluetooth@vger.kernel.org
Cc: frederic.danis@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frederic,

On Mon, Nov 30, 2026 at 5:44=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1226528/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      4.62 seconds
> GitLint                       PASS      1.97 seconds
> BuildEll                      PASS      18.59 seconds
> BluezMake                     PASS      280.46 seconds
> MakeCheck                     PASS      13.97 seconds
> MakeDistcheck                 PASS      141.43 seconds
> CheckValgrind                 PASS      340.45 seconds
> CheckSmatch                   WARNING   252.40 seconds
> bluezmakeextell               PASS      92.52 seconds
> TestFunctional                PASS      1122.78 seconds
> IncrementalBuild              PASS      340.91 seconds
> ScanBuild                     PASS      999.82 seconds
>
> Details
> ##############################
> Test: CheckSmatch - WARNING
> Desc: Run smatch tool with source
> Output:
> monitor/packet.c:2293:26: warning: Variable length array is used.monitor/=
packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of fl=
exible structuresmonitor/bt.h:4208:40: warning: array of flexible structure=
smonitor/packet.c:2293:26: warning: Variable length array is used.monitor/p=
acket.c: note: in included file:monitor/bt.h:4220:52: warning: array of fle=
xible structuresmonitor/bt.h:4208:40: warning: array of flexible structures
>
>
> https://github.com/bluez/bluez/pull/2948
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged a couple of problems:

https://github.com/bluez/bluez/pull/2948#pullrequestreview-6121134001

--=20
Luiz Augusto von Dentz
