Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093514;
	b=pKMFVs9RH3k36ZeMB0OGJ4d8vzqbXJys7w21JJYNGTGWZWUBxwMWVnNG+b55AAMbCKF3
	 D4bdYF3nrJw6EwSVHxJWcufVKQNeUTCTBVlPtf9mquSvrRPQi3eNTHQUBay7IU/m1Sx+6
	 CGB0h9p16tB1oTFjDRNhyah9NSLSYCBB2NMmlFnDI0DVlZJYH46b9QKzfOEu2rmcnQQM9
	 OQ7j9351wuMNolu0j3+6b+MPMnsU92WOHpxdOf+qGxPedEP5GNivD96yeQ/N1kq5zgRU2
	 m3S2SedkmwS8VFFVx+mQbUEaXlMXu6iZqwEusTudD7jaXHu3OMNneF570mwX4IehC7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
	b=tcauGFhCzdKJF0YiqIuARI0V7ZfQ3znupWOJToUAV8oTR2HtYCYJSJ6rokad/7R9TrlQ
	 ITt0NXWZjklPDE5FYd2cgqSr+EbgAbcOE/ob2iIEUkRC4gpjvTDsNW6yAjN9IebwHLFaB
	 tzJSiZ/6GjcJxWKgb+uxrBlIY3bqXs0+92Wud+BmUylWQoNk1LsN+/Ri1jArOV1tT7zMc
	 /7QIaSnW4Jdan40VILZJ7OeYfC8uWJ2A2nDXmgI8sANUFhmL5tUzJp6/uleYLLFsqAyky
	 xcxZ03CIoMtvRB7ReZJTDNnl+OFzgMH5s2x5HrszKznvCPbfJLeZR5/MirbDTItSD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b="b/zq5W5O";
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFB6606A325
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 02:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=b/zq5W5O
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C825B3F596
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 02:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796093512;
	bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=b/zq5W5OOn4kvxky83EYfTjppJVWh6hOr62uRkHTTk86D4LYZjxqHEg17/8MBLYqp
	 pukKD0gwhmlsvKUrnO9j0X86n76ogFz251XVcYmlVcrFq6b4Gih9XAeXL8J5TBpKLJ
	 h38T95oqQXRUzCFVobENQGUmlkwdHoPN1Ny4FPYgM97woQzyjrpHwQmVBvcp65tE5l
	 CK69Oc7BKiPpSiaOzb8LSaM9qNKHX/YF5lbk1XttBbjd6Yd609ffP8cEr2Sg85xyfa
	 4NdtyVArzckdsyguHjk4PbASlDpu3HzcGbqUAe9bV3qFAHtQpNAiRwxdL3hvsjozHO
	 Q3/6HxvfdEjn47EYPozkPl3W3VCk91bB0ack1kexKf/wfVfdcDHxeIIKYc1DGC/0Sy
	 0PXIAsFbbe8u961nprGAXeYjeae831WVl5aQilZK0TRrz0Jl1roU/x9QsLJQso4bPd
	 w3LHFo2Z1x8xJWo19AliF1HBy/a7RtxZf4Gag/qXZgVQ2P3+ectSdKvOcFW0FoZawn
	 S98WqfBGP0P2KmDoBp160OsJt2zK4ocGWk/fM3hJ3USxbYBmAedVqoPTCBvI1PlEYW
	 dPvHdfxPnedXtWjaWCwvCG8Tc1HBTJplaa4i7qFfDoD7zAhIXz/HOVrq8h4ewEBKCu
	 NoUqBdI5M4M+sJFnfpCNmAPg=
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ad6daa61b0so602539b3a.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 18:51:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093510; x=1796698310;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
        b=pVp0PZ+COmjT7/9GeK7FdypC7vcu15ur0CxgYaa0Z/0/UIAhK1g6Z7YBS7F8t/490j
         Kspuh4OqxxKgaYlVrJgiCQ+pYqMElq0YOzOSjtkHdQ63tGy+5iazOX+yQbHr7X5bdFCf
         SWmjq7XbBQla/YnfSoYgg72TAepfpax9uSPg6R6kONVciCnitEWfx+udT8i6PQdg9m2b
         YoLHJOBTRkdHXihQoS104lEIxNu9mOLEQP35VgeBS1K2u6rmnqn+Hoah/4jtIEY5+8pA
         zz8tQC1JOf6502+UmuZnA5S1Cz1t85nYxMG8jEpwfpvJC4ew4y0uYS9eJcBsOnbhqXJa
         SI/Q==
X-Forwarded-Encrypted: i=1; AL+hErFOrqd60UpA6j70o8U+fQjuDwnUEyPgGOPA7qP/Hpc8w/Jfwn7D5ZqnS16amt1eYSJmybDn9MKDs7z4V+rI7PU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pWjMtPf1pBq87ddioU8WgQObuGg7UvYOKDoeAOzEJ69z1xPP0
	VFfu2lB5QPoC9rtMql4j1oym3CcJKb8qt32OZ0McuB4c2oaFxiSkvYKHp2eRHOmJFgzAQ9NHe+T
	C4409GgQxMfxw4DvDmw9DGKJfGrkCxOuu3QKpb9KKG3YhbORNvZNJ1W1bBhKJHfH7mt99PIKJuU
	ePUWlKq+Mw8A==
X-Gm-Gg: AZFdTZddUm7Mih/rt9Vq4lvAs7foKqVJ0NFa5FPH3lnyp4Bf8pdvheWT1oDeqWoWsnQ
	BoF293UMPNr4vcGUDA7nyky3ehYaQcpSPZYA3nRZnaiyLzS0j8We/DybxqtKKVJGCcdfwxc3d6S
	rVZKFWvy+kKoGrLdrQD1n2G3hS2W/+RuQK0hZGB9Fd7Lt96dO6+J/QQLHpXdX2bK0qRzZNrlE3T
	2qkTEUYgoXMkcqfCelVQDVSU/fkUkRZ3QRl35UwDn9ROPpTsLNcPFAMSZAz3cFlQT9/mbeNijTL
	CzkjiFOpeBSgXpk8TB/0IAK6w0ShM52Uquhm3/ogMpQ8UXuplocgfRQTDfp5c4YkJaP/Dq1vYna
	M5qpYE93Xm9KoAViXMhxZ8jUmPYV0imnZa8tvCAuAaYMOlubq2GJ1MY5106GytjglF5RkkMjnmn
	KMA0WatisuCM1sbFEtTnUJK6aFlX1dKo1aGnbzHRIfdtHXyTC8XzIvOgd7Q3jqopm6jAT4/1u9e
	ecx+tNm7QR0fNwUIMcAsoOn4+PaiOEVLZJKlz8ryZHHtNDyzfzYdBvjphOj8PQJkOfYvDY7rd0=
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr586039805ad.1.1796093509858;
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr586039535ad.1.1796093509508;
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-1baa-88e6-1509-5771.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:1baa:88e6:1509:5771])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f06c02a92esm155076765ad.40.2026.11.30.18.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
Date: Tue, 1 Dec 2026 10:51:47 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Daniel Baker <dan@djacu.dev>
Cc: chandrashekar.devegowda@intel.com, kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com, marcel@holtmann.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] Bluetooth: btintel_pcie: guard debug dump before hdev
 setup
Message-ID: <aw42Q0adEhZIrCAl@an-XPS-15-9520>
References: <20261013125241.1230408-1-an.wu@canonical.com>
 <20261130030710.1124364-1-dan@djacu.dev>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130030710.1124364-1-dan@djacu.dev>

Hi Daniel
    Thanks for the thorough testing, much appreciated.

BR
    An
