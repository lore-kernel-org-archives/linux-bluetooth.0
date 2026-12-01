Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141876;
	b=jGYVI6pfYig+ZihscWf7LFIMA7ULeLXs6U9skcx2qdIzKlN7gwwCrsvXhSHySQ9aBZrb
	 qb6pOawe9sw5TsiIj/Go5/q4+pmJI/CDLgoijenEB2SiwSeOcTdZaBCK0Qbo4R6hXERGT
	 TarF92GtKAmcYcuVdN48W4LDLgu7LvcYTooSdHQFOIMgFiZkVzHucxvO85VX2W/btlCNJ
	 Mcf1lXYfmuSnw6mrl0B2CDhByBP8Il7CeQUX3dCT2pF97veoalZDoW3p0aYc3Ax1b+LSu
	 CfnnmuFweC1dW2yn7ILWHhLY7G2E3/lWXr+A3UZWi3J2zcs2uPvOtee8lwPnUlDgDqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lL9m1qepieZo/S27kS1K/+LxzUq7SeVXueTCljMT0DM=;
	b=mvP2sAkRxxV0pZ5MXxG6/JB0eWeVlJNPzD6eLL+FQgQQw9iatv0AGed0CVlpMUL1j6uR
	 iFQ4TciVtgRsqycx1gkgBe0/OawGuooEFG5ROyROKVsA4j0eVT8HxBCCyKlEUS2P1v1Wn
	 X5l0DY9FoNCVvl1HiXzaJlFeFDMsybPXrnCz64hRnkpRphaXB159d+wxRzoSOzQRaSiX3
	 4WGygsOxSCJfUo8jElEo2xOPvfBn/8ok8ycWhQmIJCxkLncioHm0hbKpbzQeoRH9As421
	 7P65BKmdSTrGItCrTPwx17HW05Jr3+B1239Y1bY+o1BhAuX03jhY//1hidykXG5xFdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jzoGcoQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054C8606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzoGcoQ/
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-675617e81f9so14028387d50.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 08:17:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141875; cv=none;
        d=google.com; s=arc-20260327;
        b=Cooy37vZIarh02pmgiJnILvfs9V8q9RKpaWyuYxv/tfICSKhva+IUT7ErLf5tS0k7b
         S3RCEFxQt8hMFWG5r+j83B73AjFiwVyfjNKgzH5NG7HhCYwIcOJ2HVTneBDxNyABzgYP
         6wISupUe6VatnkL5lcX0HFPXc6Q9dQdDZuRi+cHVzuhJOuDW/QB5wJ8AHytbDh3f3NJP
         p2WnOKTbt/EG18TfD63qRt5iCLk2lX1OnXKPsIH/E1LK75b25da3ltYkEQaMxiKDII+x
         u2r/wmGw2dB9pVWq6kbwp/i9HBVYLmxiD83Gj3JEAHRPO+tlnCGvR7mDx/FoufNf1bVm
         TdnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lL9m1qepieZo/S27kS1K/+LxzUq7SeVXueTCljMT0DM=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=rIu2iigGQ4i+J32cRdJnwrdT+ttr14eAkGuI0RgX9MupQRug5SoYbDNPTL5blgIU6m
         FGT49ObIrrNcovlkC31tVPcoeVJMl6hm6zR3nrhQHhtGBn3ygLONh3fo5o3/a9R0qzXQ
         k7T6juANJ7cWTMdiXS1W1tdmBEZENdNLZsN7oqJdusjUDLtjdT5ZHy29PjvWOSSygvZf
         UwVyGVPuKGICUgFsITkkRIVJPCC2nHZT71iTvM3AiyrdnbbSetEIofHSfYFJDnQI4t4z
         B4j9jqZWu4ALVK36GAfcxJsTNJNPJzxuC6+knoc2rFnHPi6AFAYT0l60OFwvLePjpdf1
         4YMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141875; x=1796746675; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lL9m1qepieZo/S27kS1K/+LxzUq7SeVXueTCljMT0DM=;
        b=jzoGcoQ/EakRP/I9S3K2rNtoLILv0yuj+J8gTJAktKJXQ/1eMFpXGHH+n5hmCZLyBQ
         iyRN1DFERHsqgdl/WJFOjitXt5Oass4wNv5kT7MpGRvEUoi0ejU8MKS/xA3wllf5xiV3
         iJQs47xmmQiykBkNeE+zlg259GKSpgcTe33Tcomxo79q/JCJz+Sd2VLjkcEHtWmC3/Fb
         vkHKTdrTGHVU6qdNguF6A4KLxdlvgsFbyygWyG1/dkTnSYpwrl5qNgDmSBjkNFQW0c9G
         EakG3eM9AjFhvsj+YrTKG2I26iL8LIyUiJL/VCo8YzjRid6NZrx0ZjXmA9fWDjG/+/ns
         PtzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141875; x=1796746675;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lL9m1qepieZo/S27kS1K/+LxzUq7SeVXueTCljMT0DM=;
        b=XI+dhJy6a36FoEwmJJXhH4wNYcfHRYSd+wU4v1grsu3Cqxy5Jy1RPZDkWjymRCgbIf
         dQPxCDVHFqpwsv5wzqkT7DPQ/NpZMq3F6ERbskX/XEHz3cgBlCR0Vn05ttoabDaNsAQE
         RYEWSYV+jh1yqDk3aHK31SaJJhDaq1zFgXZu5JDLEOBjxJzhsq1X1a5jPgqW/mpx6BEa
         hs3FAefIJvaIpbvCQ+jH8xclrjPVCKPRF6MqloUhCZ9TNHMt84bwAoL+SfwDZrWE+lWr
         Nnag1ghZibzK7/R4nqp9iXyTSrV4xUuFLVh4nrg1efaCob1DMM958+6A5Nw0xisHxKWk
         2vrQ==
X-Gm-Message-State: APuU4Z8nmbTg7wXqzoLJpsSw6bWxLTNJXJde+610WDTo6JvLJHAthStp
	/3lbUqJxJLR6BEL0Pzce7xQobGiijWX0IiIe+xfVPJIfVlnoMgAC/Q+JkN12zQuiNAqx4nwqs/a
	lmNzeLSII5VhnDf/5bSANq8ZvpUUcbxVVZaHd5ZXgKw==
X-Gm-Gg: AZFdTZfQxbHF0q3NHYL9icRDXJAW3l1H4SDCOdKodoriXmBf9I2DqasnvYbsu05vGVt
	PNlcCJVJzs9dk4dvf8nq6Q77CmOJq/Jx/aJVdll8c3Wpgvvd9P1CqHFUdzAAK3jDBzMhCwMwr/o
	BuRueTn/LvQsstOCCzls4JZBCT44UByF0048HJZwOrD027D0sR4uKQWaCkwUxsHUR/q5WGJI0KX
	Q7V/0IHLp3IzE4bNNz1+UvS8GKqBJEkKQEvquMhjQ47WBtvytdFW3B7ez+ptjW1sXDu6pnlI2Uq
	tWFhwcxoDpELySpBpINGJ01Fo+Qp8Gvg4SDlc0YjfLj5/QzmkxZwgDmmdtSTYlfZoveB20MjXgv
	Aq0k5kLtXgagF8nQnj5p3PcEisDD3gbb+LNUp+B3sA7JI8D93KwRpwNSofm1jQArciFMKnpaV3l
	nGT99p0OLiGAFYT8J8oSQLvAmqbqP5bLMWPYX2S/r6JLn8aKoBBZtV52JlRcA=
X-Received: by 2002:a05:690e:440e:b0:67d:b08b:ef96 with SMTP id
 956f58d0204a3-67df444f139mr11430337d50.81.1796141875085; Tue, 01 Dec 2026
 08:17:55 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125165857.1645242-1-simon.mikuda@streamunlimited.com> <6b0773a7.4e434f19.685a.2df6@mx.google.com>
In-Reply-To: <6b0773a7.4e434f19.685a.2df6@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 11:17:43 -0500
X-Gm-Features: Aa3M54qGnTYrzRbTAgt9Q1UBScLuJLpo6laSmdIkCFXUaJhS8ui2KOmAlv6uTTM
Message-ID: <CABBYNZLXDg-GUrp02ASWKWsziHG41WQTyAapAtmR6XNMFLbPDw@mail.gmail.com>
Subject: Re: [BlueZ,v3,1/2] device: Run reverse service discovery on the
 bonded bearer
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Nov 25, 2026 at 6:47=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1222362/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.00 seconds
> GitLint                       PASS      0.49 seconds
> BuildEll                      PASS      20.74 seconds
> BluezMake                     PASS      312.85 seconds
> CheckSmatch                   WARNING   318.03 seconds
> bluezmakeextell               PASS      100.47 seconds
> TestFunctional                PASS      1231.79 seconds
> IncrementalBuild              PASS      344.07 seconds
> ScanBuild                     PASS      1212.94 seconds
>
> Details
> ##############################
> Test: CheckSmatch - WARNING
> Desc: Run smatch tool with source
> Output:
> src/main.c: note: in included file (through src/device.h):
>
>
> https://github.com/bluez/bluez/pull/2922
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged 2 problems:

https://github.com/bluez/bluez/pull/2922#pullrequestreview-6135137682

--=20
Luiz Augusto von Dentz
