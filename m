Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203162;
	b=Tqqly/9kV2uzgLjrquI9aC1QfCAjzrxaskDdelDtOaeV919HwPwyv18dzxICtACv6HBe
	 O/wLLEhUfyTPB/SxJrqjW+NoDNkto3GGsXnqIX+mcgleExCltlfu6NRNnl1M7YB+zEQeK
	 2QcSU6f7ZpnP9uRXkEHUDBh8Z5me0wyTFYn9n1gMko3L5dLhT2SDfrom127tWn+7X19aK
	 d3bemEDNW7QL0l8cctbL4Pi1rT2DUzhYVhRIUfupND3h5bdw3uSr3wl0K6rjQnpbtmNQG
	 OkvuzkW/I70OB3n/Ee3r8Lm92Z3sGEEwWTaG44d7PV3d5ciyfQgvl0a0Ba9A2yNm56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=uv03gmbWGer4xUegjUgq7vEsg5i7S4mluLJqjvaid+Y=;
	b=tyhnR/NQtBFXGBHerD4+UqvDWcKDyndVeExoHI/H8m4KCHHN4H91r7W9iCrlMw8oV9Qv
	 BfEcmzn3Lk/PAOGJYf7KjmQNSw5WLunLDMjvSxLaZ/ofv1nWmAErFJpghq/ErWJsdb+Fx
	 kV0YvTTQ6INpfgBCumx4iWE21sGgB6UA+12rOpIPPurhNXMBz1LYfwgLt5ZpymZnCjIcW
	 7petl8Z3Ip1tUYRo2uQ7NyEX5JzlDOaNMz3Y1Mg5n7POmfq5bOt9XlCC0xo2WLqf1/yPh
	 1b6bW6oTMWY3/D+oRuG/NLoLxM3wVvZkOmFpwDO0voCHmiJRaqCGTJbcXqezQ/GChEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcfrmZwV;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE98606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 09:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcfrmZwV
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-537548b811aso102363591cf.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 01:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203161; x=1796807961; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uv03gmbWGer4xUegjUgq7vEsg5i7S4mluLJqjvaid+Y=;
        b=UcfrmZwVAs5BooyTxuHUDHhx1swWG/1pclWXObmnc9JAKQcH+abPfIM8tlt9MsaZoz
         K78dKWEkBbl/VQbbp4A9VDMqmszfBerwdeg8WHJhSKYqiEpD5Eo9LdBCbD8Rfbpk8ZEw
         T1xT4xwFRkxZk1HpBorze7VDTbaJqg4I9qSfOdBrpRrg1CsQnLBxn1Vn/nNiun8q5TqR
         rkPHRKcWzaa1As60gvlyJXeLZD0T4+Q1lKZII4GPTHSW3+qM9yxtGVWLQEPD8ifLPQdL
         WsYyrS2g+f5vdJLwZLJt5eX09zx/ZsFbe9eHMOtT9MB2ZLrAkWCBOFtpPU6++OYcyoEc
         GSzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203161; x=1796807961;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uv03gmbWGer4xUegjUgq7vEsg5i7S4mluLJqjvaid+Y=;
        b=e7ULWRVddROVMrkPDZ8ezEf6Cg+PtVwSiCcoIeINueOfgIVh3G4BZX0NX6dBVw7HjV
         CrHtB3VJiXgzMprBcVhx1aKW/LAQaMLOxHyHWvLCf7g2akCzs8sDUFcrjSoxigFEw+xh
         DuAQOpjdxd27Oe4RalPQFQV8xSOEdJlLRwSZ3cI/K0E4NBj6Z3Z+GKTJ5dQxhZkyeAF5
         LkHJHilH9Aj02/r1XF/ieQG+f3yyuYML7pOsqjsIH5izmR//dT8FRCCzikYf6+dXnalX
         jIb+++OQeKKP35cMKsM94OMGrqRQXlXKHZdXBQwgdERI5wziCOgovhGnDs69UuiWr9EX
         BJ3w==
X-Gm-Message-State: APuU4Z81RgDUvCQ50UmENgjq34nfkIER+uRr9KxzVTRuEJy/xH6VWKgS
	h3nFdx51lt+DddqJat/g3+aKE19gixscVziaEh5LclV5DQZitdOJ5XUXabOOOA==
X-Gm-Gg: AZFdTZceBCO7zpHIGasog/gzpJV/eQCDqdDqH7UYmUnrbthV1g/zRavYrU4gOnxlK/P
	d2pmy5M6IfOx3Yv2kM3Fb4MbpG+q7o7YezTOsULV2V/ibOIWGT8/A4W5D+iohZVdOY1VnvX81GR
	dQiHD0KcKbcJnsZIjSmAi+/WKZIYEG3jbANugmppbBlc/12ouqX6goCL/z3uAn/A3AFgXNWyG5g
	orc1RMIYJPRVONljyrdcpqg2W0pRdLOiu78zB7tPDkytSS+0agfT+86bsULV4IRMl8lamWf9fzk
	1WfychVdVvdaUSCl/9KseTh8UiiMKTCh+fe/Dw1gvPV1wc4G2rIGJk2HV30KqcsmZBSOk3M2V/t
	nWSf1CkrumfF4ow9Xbkfqcsud0PrzY3y35JJh0aaqqigy+tG/L2VzeYY93gTPwhumSdg4YCdbLQ
	+odBMP1lw4oa2BJpYV81ywWx5VzMlcGxOZUyTJ6VmN5C2zxCnma0VFxbrMcYUjbsCIL6nnUsTUn
	AgNAkD4MX/GPMHmCJG1K+dy6+G1/OWy6YSrRo2bZyOCsZHAkZ5OBRodzdqB+YPwU4g4Y6Akhwkn
	yVXR5OXEXTzmJj5uB5nXsYBOdTjmHoY=
X-Received: by 2002:ac8:5754:0:b0:535:a5fa:edff with SMTP id d75a77b69052e-55d76a59807mr766754621cf.63.1796203161011;
        Wed, 02 Dec 2026 01:19:21 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-138.compute-1.amazonaws.com. [3.41.210.138])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm336920881cf.2.2026.12.02.01.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:19:20 -0800 (PST)
Message-ID: <6b0fe298.60f493e6.1b3491.13fb@mx.google.com>
Date: Wed, 02 Dec 2026 01:19:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1932220881551527377=="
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
To: linux-bluetooth@vger.kernel.org, bernie@codewiz.org
Subject: RE: cups: Make printer discovery work again
In-Reply-To: <20261116112931.1598858-2-bernie@codewiz.org>
References: <20261116112931.1598858-2-bernie@codewiz.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1932220881551527377==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       cups: Make printer discovery work again
   Pull Request: https://github.com/bluez/bluez/pull/2835
   Created:      2026-11-16 20:57:55+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1932220881551527377==--
