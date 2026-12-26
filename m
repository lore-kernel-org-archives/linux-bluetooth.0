Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265805;
	b=2UoKnFPK2WNl+J9xjVzjIQ9ITw8HNMcHhwteLoW/5SKvHBuxN2t4G5DOrbCRuEQW77L5
	 ifxjfTEi1HmuOS+4+Uhi8TleIy6Tz0plfAkf2E4fgV0CmYeUYyWSv/JeSYB8/37Ogm5ph
	 tuArUy9Azpe4r8d+bbp46GtYlBxHzMq2GpLWJByuy4qCOzbLNbmLpZ6YPVDuGauCJzWbV
	 LjQyWGgMJAA1EGO29i+Cai+bTLtY3ZyNSpA09d610lkkf7IsK6Q376+oCVEIU2nn+/nV8
	 3qugwXZnxQJVxJxnWvKJmdOfG/jHexQNcRuPKlxYNgDjoevP91ESoqQAwf52PQ50Fyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hZpmIGLcfC6RLnIj6uzCsYmf5QHj/TbAjCjKlQcx5ig=;
	b=FMMBWu3YGFDYIIvZulTmCrP2VwnbEUXMjw7/XD5cbmF7CbKfUE16pqwnPPiktTW4IsDY
	 0aNsfpxqSOb6eZen5eB0I77lkXIg/MN/7W6hyEuh7DPeQ9gbTd8XYD3c1h31512XBPE8n
	 LXQx6Ra0PuIY689fMGp4qHzehoqU0IF49U6Bydi3Cf5yAngp4ZRFpX2C5pPgbpg9KRoot
	 PzYbX+VtsH/8l9LGvzJjACZythQoARUBmWAsDjcXSX5WtSF3du/HnEoAlPt16nvUzM8aw
	 4MaHr1dyE9KdvXmXSqib8oqOq8UXROh6n34u+OlDGSC2+g6TjGUxLe6qg6GINgEA52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjWOJwL7;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D2B606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 06:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjWOJwL7
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f717c96531so23590665ad.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 22:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265804; x=1798870604; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hZpmIGLcfC6RLnIj6uzCsYmf5QHj/TbAjCjKlQcx5ig=;
        b=WjWOJwL77iVqJOFj6Sf94CtpYGQEL4JA+qNdDTovj+AHoNY9ix/F8SLQYLxf0NL6sm
         QS5Bdem5CPijtZBDaf85NHkRPbL6J+tl49X3mz9FF5FfqDq/8ckYEvCGRo2DsFMif3L4
         VCS5nLT5i8Ve8Y6yD1BPL/3J9oocyRHmHPBJIt7NhwMMnSkSPPNNl8X3UbCGqVvm7iCc
         zNV2pkpq0bFKTYR/G22IzKDChcSbpMekL9gdAouZIr4pabI5pgne5vagppLoDsMh586l
         fmQcHwqbe1uX6WS3KUW8HSpY0HcbGvsoxzkJP+M17YxwhIrvcC5oSTWlxAy6wS8wmcjl
         TPIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265804; x=1798870604;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hZpmIGLcfC6RLnIj6uzCsYmf5QHj/TbAjCjKlQcx5ig=;
        b=Z0QueLKROXXfh88lgBnhPIwsreVH4TabvPOB9ttZWLjVqvPW+dsBsYE2x7RFGto1N0
         5Dj5XWEjsNjWzw+qV1X9fHuvTwF2NeLOCprZL5aAuXvcUATXaUKUH1QWpOwj18VjFy3u
         QqJsdUawVyvXLqYuAciy8E/ftbb4GhJxF1HTBRFY+4y6sdKd33PFFrhvTm7lOLa3DmpZ
         LxeK7246qZVMuD6LHgHlxBaHW0PJpjV1MguXupiJwIs+1Cxi+bTAeyzinubughtNUIhj
         BEpN1MOjAYtI7Mt79ua08/yiYYbhfnoggLhmTgb8emp221+Kv/cRDupff2yR1NnGIZy/
         8t/A==
X-Gm-Message-State: AB4q+uGSGiyDIdPmzn6gJtvA2ybz/3sxzMWXhSR78K2cKaWx9EXn782y
	5B9FZTCM2nTl8eOBjGgzYb2QFlkOe8jiqA1g5us7phJBB7xDqIvIenYKOZaFGw==
X-Gm-Gg: AZFdTZelyt7vRp4i2n+FyH5PSJszrGgIKxrOHtkxda7g3ZJK6/+moHfzyUgSNq/2GxR
	O0U4sAuiR+zAb8AkDn4w7REpw3H0/HRlNL6IU7UCVcwzQl9mK3dIPQfXvYnWJNY2bVErpmiDXcF
	pQ0XkMURHnbmutfh9sw/IgvTOIVv3enS7+z0Zu+oNOUYGCmHfeuarQX3cwgnpD6qUpHUMx6zkAP
	g+yXj0WMVwvg0yG0xhqHceYWD3cJe8QqfISj23xCtDCwWwd/DfAs5WKWZfTHMliqftUHumi16Yj
	0bvorpuFVE5pRUhLVgll2TriTtCbt9fibztXCwFfr9euqn+6pgMab0DvI8Pc05hzav+YOV38+FM
	/QvFSpwyhe1tf7f9PUb4yna+BjrDkXPSTaeVnZoLUgjbwyrHLStUJr+qxcUIum25aukT+yqpmP4
	vpRSvyjL0256UEXr7Qr+RiPt5W2dU8apRQSsAUNki48aKW11BBFe6McM4cvSrHOYWE6E9DS9l0H
	A3CqlXiaQHn+G/QsXfBhNZ9SX2IrRqC4XWJZ6GBBefnY4Ey4VYqW4x/vIoxbCw62F2PC1v1s+su
	OJOP4AN3IYHQTSRhSnBuX0AgfGqYTIOIwlGiUVHwB0cpIpc15+3pKvwPVaDUcw==
X-Received: by 2002:a17:90b:1a88:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3bbbb6beed4mr9578396a91.29.1798265804068;
        Fri, 25 Dec 2026 22:16:44 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-136.us-west-2.compute.amazonaws.com. [3.42.157.136])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4633e8666sm3590963a12.10.2026.12.25.22.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:16:43 -0800 (PST)
Message-ID: <6b2f5bcb.c9853e63.21733b.b096@mx.google.com>
Date: Fri, 25 Dec 2026 22:16:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4125526171283627722=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: AVRCP browsing fixes
In-Reply-To: <20261210103224.491173-2-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4125526171283627722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       AVRCP browsing fixes
   Pull Request: https://github.com/bluez/bluez/pull/3020
   Created:      2026-12-11 01:17:57+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4125526171283627722==--
