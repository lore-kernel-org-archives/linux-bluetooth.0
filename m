Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994177;
	b=FLb7z3q7UlNNhgZJnK5fdDekUiTaC3oF8ngMnH4AZdCqJQvQjO9XBNsIAXhlgs/LehSA
	 /j9hblJx7DGP5w+NP1QmQU9Zh7j0kEsxxEn6KQ0/XVxyedBkow4XQ8TT3W4GBOMdmL6YT
	 5ktMcwZqogcIdxoIzn6BiCKT65uvXb/enyPUsS16qlNRazMvwmQWXWdQD/eXittOTEgHA
	 UBIlUj+Zu0pyIIyk3f8/zocorE29NDLHCfAB/uJW3JQbjKzkyTfEGk9y26qDhH8Jv7r/o
	 wj0dsfPno7doLKFcQoB37nCSX/KoPUL2Z4/tR5VRVKe4Bwx8gk6AyhCWgzke4kZRpAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=imguSekwnVWGFlkVY6uXw0DOYOit2dYLD9JlswVzrVs=;
	b=DrX8tln5ytzagTnrpH328C4GLr2TMnOVb8HdByr1mW4cepJw+b282F/m+EnEqzL38J0m
	 27w7qc75RO7u9WxQJ9MGfsNL4Txhd+KD3rUDJiVD3o/WWIwOkxw5bCX03gWnTqQL6q2ai
	 tYHbLSW9AvsLrfyrW+Gg5ltS6n2ulitgVYnCBEKIdo6TodECJx9gNrd8/wBwy18oxXymi
	 07/ofFVacWSvj7yBhbV3zl5ZQxkQxQ2xD8qxPJPMRYIkZdFaElxw8D70uk/pUcQiNnRe0
	 onB1EtGlyj8d2+M878YFCnWSV/UpXSO+Xzv6LyV3jV53vtdi6BaR5s87VHdolicwUWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXNa4rBw;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A97606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 02:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXNa4rBw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso1138292eec.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 18:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994176; x=1798598976; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=imguSekwnVWGFlkVY6uXw0DOYOit2dYLD9JlswVzrVs=;
        b=wXNa4rBw1PVuRBzbb0z5JVpbRQs0wyDgtc3l3TcqWmx4TV5EaXo7geGPth7wqKG+j9
         J458GyXNYFJOD54dM/N5SnztuFihGwDKtHMaeKuOD6xf+J5a4bZhp+snsLIwXpO6JvQ9
         jmIXSRdKwx1UrgFesAz6zDrxvUy9upy7mS8pkdXrSg0xCebAUhofUycevDW9g2BlXvEG
         MSfOYU3F0myTSWHQMk8W919oWyStd+ekW3MIYTT5RUMyMERIX1lTdCTUeoawrHdHk1uY
         IMn17VV/Y7EU5RieYnA79p23IhOYey4fr7ljuhu5LmSbI6xdGS+rppzMDPy7qgw9JQsB
         FYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994176; x=1798598976;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=imguSekwnVWGFlkVY6uXw0DOYOit2dYLD9JlswVzrVs=;
        b=oTWZo2NG2SE2J0U1DO+1RSAklN5H8STYbLrjKM2IC5QRTvQNwrTizfLW38bVf19dAx
         ISGu4qzlK+VD4/e6k99H4cN7q+3UgxD1/fdm+uYXiqq2t/6ZIJV03xedWhs3z5jHNEPL
         5jFEAI1iUJTSOfEWuRemfLsVWzOWVlhk8xDkO+QUHhQWeB43FFNFjQunKG/zeIs6+/BL
         SB12lG2NG/CUGPdg52U8q1MTj0vtbiHu+HIQsxWiRa9Kt0fnt1BKTA8/uJohb6h4obsB
         ecHbv/jaLQSqiI/g3FpVuPQLp4+Bwm4XGgSU/408keQlL6KlHLCY51zjqz9Dugxx15Ho
         l9lQ==
X-Gm-Message-State: AB4q+uGexKVme75WLsjQv8ObpTsuJfzxmROng1vEW/eP4FXlox9s5YeS
	FrpVS93nDR/+H+YQhO8K30fq022TQANRsW7BxzVvbd4wdUz+vPY3fJ8iZyewMg==
X-Gm-Gg: AZFdTZfs8E9GIDu/fKGAPQ3HpF42TYWuHZu8czyQ0XgMVTzde1tTKXekgQDVqOKQL86
	YoANbuvJxfYyf2pBntok122ftoidhFBcQlOMzu7ytPy+LnZK/PcPn0UWk3iO+r7RRaATYy8rdqw
	6CMN44oqdX6BeR0rIHTSZ61ZVEq2x8/93AtWOQc7TQbPjBEuur2tJZNv5VFYvqfMtYcik5/PRA6
	RdquS7nrVzL+9dRaySs4z9Gy/xXDOl2jrgL2SgHAj07pxFWQXXlCpIDlZLiXFsDv82sWEG5aOiB
	SmkPvAN2QzWfSeUKw3z/X7FmIfaWOh4z1c6gnsBL/olpuXuax8+PWCbCTDtEhJsqsrgyPhfpNNG
	eb9QHZSAQnRTKYerdOCvHeSrRxgNz721OhnI+327FaRBm3AvaEmZcUhYBkgAP4Q8Tb5xrCGt7Lg
	+fH2gKOIBu9F0QvuGSr4ZAC9FsqaHp9/8puaTf/l5mI63ASUzShxvpfnF6KTyKc04SiZ2eeWh0h
	jz5fi6zfphIDxO97CRs+HWBZ5tkVVT9bAwWMuUzbDTOCiUcA4neKW1zqqWH+zVFALLvqAjseUtH
	F+iFpwo=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr5786899eec.9.1797994175741;
        Tue, 22 Dec 2026 18:49:35 -0800 (PST)
Received: from [172.17.0.2] ([20.168.103.58])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36333830c88.15.2026.12.22.18.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:49:35 -0800 (PST)
Message-ID: <6b2b36bf.c1436019.35ea36.ae38@mx.google.com>
Date: Tue, 22 Dec 2026 18:49:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9110699496029653795=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: monitor: Add an OBEX protocol decoder to btmon
In-Reply-To: <20261207162326.1412997-2-frederic.danis@collabora.com>
References: <20261207162326.1412997-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9110699496029653795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       monitor: Add an OBEX protocol decoder to btmon
   Pull Request: https://github.com/bluez/bluez/pull/2991
   Created:      2026-12-07 23:23:18+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============9110699496029653795==--
