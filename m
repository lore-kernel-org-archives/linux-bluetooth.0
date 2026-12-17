Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528408;
	b=HnItMNCw6+hVYKjupvLjB53D7Vte1FYUxOx1YCD1L7SkaKf3AX+kSptBnrwMxxx014IQ
	 bm5stnDPXapCVHius1azOXGpsU1xG++Sg5crjl4sUPxf1NnHOYLMzZJYkg6TRD8R73ZVc
	 igs9GcXhSOkw2z6Ae4Y1/kXTyQYG7af9TS0TAbPaLlJRKhlx+l9CpH4tCeSInNSML6J/D
	 7J4bUIArpl3NIu6VdU98u9JGphVErPk6bFp88mSTEN6r9UxdPhJz8p/9wtYbAvIQavKtM
	 4gbpDRlByAfRDAJX0eVXxThDrD6Mu84E8h2glpJfTy6j09hTWKXa+pyInLRt4umrAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oYuHab+jhsmqTA3at8VwgLpqmKyREWblfjPQ0NTUTk0=;
	b=saMH8MOQ6vvJFVBN/S/401M4+0uEA/7ulJApd9b+vgz3jUnCG/2qMb7P0PKBpvhhzwn3
	 7aRDXHntrT5pk4Qx9qFXu4UpAG3lmQL29VBcrtNQmck+5aIw5NOT1PNU+zA1fUkmExADr
	 9hsoHFsb6f5qvJzTNTz9v2yVDnWaRDaEvl6mTEQ+kTOZvoGmrinA6s1dZKnj66cF7ZAws
	 WYZJ0Yya5F+WuCInetr9VBjSfgN9wNCvbcqsi5YIVBnaCiEt37U67LDOcGCFBtOjVHgGG
	 WQiswMqUgjQmda6CuPrKUwqmak/SLbY1fBUvMfMN5+WyNqpKCiAOwJjFb8BGpdYlXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDR1RGvb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11847606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11847606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDR1RGvb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf7625cso1374861eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528407; x=1798133207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYuHab+jhsmqTA3at8VwgLpqmKyREWblfjPQ0NTUTk0=;
        b=UDR1RGvbXo3nklrmnsSscgswZjM3r/hfx6Hbjaqt+cIeH5VjhJc08kZM9uli03mE/8
         OwR7g6lxSYLHt7Um93pZkoMhQBHUD4QpVK7hZdc99YWY4Wa8NL/H0dV+DgHZX2aSwYj+
         nqx9vsMcsY+TgXDDeAyThCadDIRRXoy9RwoIgtF6EJTIsfviU5kqfWGQGvBv6RdQO8Os
         hkv7NRDAuYf2M99jqCnIbVMHxESWMWC5P8FLjZHkHOGPLIbtBLSrTxV8oXLZKHQoWEw5
         eXpElulEXUtNEvzrNoYJC3sDjFuYZ0FCVzI1ABvREvuheKiAyk0Ve6GyBaltWakOSYmm
         +8cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528407; x=1798133207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYuHab+jhsmqTA3at8VwgLpqmKyREWblfjPQ0NTUTk0=;
        b=0I1XRxnOVPBkiSFdaPAru5B7ElFu8oL3FSpuIEEKNo+ZTpMxKld7xhn/GMHmuPwp+N
         RPOuuwIq5RVCf73UiA+Nq+KDZCnfLrx3Tu8547PE9ejSDAxKvDws7e0XteblSVVruPZM
         Ojm+jjPjZFMkwGtaeOxnSBehoK2ma75jfe2pibpnCSSUkX2nlYSh8GMqbUNdGV+eAt9Z
         xh2wtwB3yYPhCGL1it2ENcThET5U7dorLP80JgDtjJJJABkBVQq2wJdNmS/2tfJJJBIE
         WHWd8He97aXnnAb7b8riCCS/i7r04TQtc4IVkAfNHw1FrK5JZLCxkyx69qAbHADiE+ne
         nkpA==
X-Gm-Message-State: AB4q+uE/6Lw8KipcF4qxg1M3zykKacUYoKzH7vwRsQH53LjrW461wwAX
	hxvsnt5OWIwv8CMLNSuuVdpI3BIC0y9sP58eSFZpLNivtfBw271qzBxPiAGJyx1b
X-Gm-Gg: AZFdTZfLwHOb3nQZAmMEZsz7zX9YcnqPS9P4j61dqAHhgbgaRvle9LUK86rrXWD2UEH
	li2OA8L2yNqdmVPQmn+NBiwx61gsbuKURMQNAQA5yevLUNK9GE3v1rzEPDRxo4Rm3nH264HhNso
	MACVdp9gT6d+3QQH+t4QEjh/zbG2zh3RMFP2Y0XcgMaZSiwXPSKDU1N68/W3wUEG8LtnTdf0M8+
	RzvHfdBbB2bxaMwhmtqOqRj7Evzuwhe7gU3yU6/orNDgIcM9RUJRMUP3e3MBeFBFKiawHE5YD3j
	5oin6xxE2bWgfreFlmeM18v8lf50up0Qegh1I/kW9m1Br6Koz8UFBQz1XlJ/0k9eUyzJhmhbGOI
	YOWn+rPKTflonNdYXwWY9IQdHrtA+jaONdJfmkTK8GZLbBJiJsgzJSw0PvbZDVEH6tuG4l4p3zX
	sDfqrNp9YYEYDLn8ZZxkUphw+tU4L/R8BijwrDAS79ZOOHb77F0eX4JMwB+0/zwGMqTW2nQhcEe
	J8fqswXeoWy3utM+dCr+bKzEblLBxjX8slMjde7FwmJmQJQIhjOrOmmbFdA3VHXYhMVqZ4Ul4Iq
	t4+fDHtsdyXtTmrlvPgGlRbAMw+k45i1CbDDNrTouaEX4FMhs43K+07J
X-Received: by 2002:a05:693c:88d3:20b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a726472b7mr1972245eec.25.1797528406948;
        Thu, 17 Dec 2026 09:26:46 -0800 (PST)
Received: from Notebook35 ([177.52.182.173])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm14235726eec.2.2026.12.17.09.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:26:46 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: vincent@vincentlarkin.com
Cc: linux-bluetooth@vger.kernel.org,
	luiz.dentz@gmail.com,
	marcel@holtmann.org
Subject: Re: [PATCH v3 0/2] Bluetooth: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Thu, 17 Dec 2026 14:26:42 -0300
Message-ID: <20261217172642.1454635-1-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216214420.339615-1-dfrancio@gmail.com>
References: <20261216214420.339615-1-dfrancio@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Vincent,

Thanks for the review and testing on v1. The series is now in
bluetooth-next (2eccc302ddc8 "Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY"),
so your ATS2851 patch should apply on top of it.

Diego
