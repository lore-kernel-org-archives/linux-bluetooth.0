Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933307;
	b=uaJj/MTMrKitni6sMBapbd1qXm7ThY8Xxp2/zwU3yoK45i+0+MDqVbuz2XewwWebUnDh
	 l7nB+BM8qw16SLDM1nxBV9Qo/q3H6byPMPTrm31c3JkkZm5d0DL+2/+GGNx0fWBeRwrlZ
	 0o0CdgwhTADjbddMxjKmtOTPpKLsHdfyFHco1Z9A+ZuxjObkE4PRp6BP1Wxm9nHxFZ8+H
	 DvsxpRkjOcziwV+1veB3cJUvCnLDnfWWSuDhxK6ww/ZYGS5AElhtIDWRmtdpZkOVY6MQT
	 FUBBeNaXalNDGhDSGq8hS2uhqlS/SldHLo/yEvW9+k0DnC43EqpkkhDQOX0oEZdol1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9eL506apYT2P7aTSWtxXbAQ+PAH2+VhPvCFKWD+2914=;
	b=xeExTPjJJqJLfw+fGCG3lU3A2QHC03+ywOtMW9DU3MoYEDMXTurLhhKm4s8iictXniqH
	 bfaQ3FsMLJ3/3rwXAvrUuCtQurKFEwizO9yOdM5OzPfEZPEx+Gqln/MJ43qO2/sl+gign
	 UHBgK8HYENH/lBiRRLGhk44MIikPTFNcRHbwUfsPW8TeSd9Hv5+bgguoHWhlI4rffRskY
	 7KehOImsRcsDYyW34QY0PQ2XbTSDNSQNxiV3t7FHUN8rvxsS55OWQKYoxiG3H0KL0c1IM
	 zN+lAWrQ9YmuHztgabkux6UH+1geyYy7/M3sEAiO5BchWe+PP1fHhgNaCQ2EqCdqMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJyAe45g;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A547E606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A547E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJyAe45g
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387609bc451so1269855eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933306; x=1797538106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9eL506apYT2P7aTSWtxXbAQ+PAH2+VhPvCFKWD+2914=;
        b=zJyAe45gdDkJpznFHZHvdXDwf+2aivqc8xIMhcZ4VPpSgCuEIfZPpjFz45rs8rslt+
         MgO+K+Q3W6wxoUPxpdNf3j/b49RMXIz5R58WlskvMb+O2qCXyF1SWRDace7rOwAgFfIc
         lk7MG1nuWRWzC9dA4g6UdfUV9ymJGwlD3MfvnW6DJ7bjcoEcBNbwo8OyxVaPuwOpeQoz
         pPgJwvRr4Gjc0u4SgMSO+hKcli8vzo/AcYh3laUtyqYW/1rJavDtVqCjr37XY+8fRFfS
         x8+abyGZiDZFO4Ti8J0nQDhEjoxhn6fCUGONcQZdgdDsEpZL8S8DAvI8tXNe8McUvpD+
         s3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933306; x=1797538106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9eL506apYT2P7aTSWtxXbAQ+PAH2+VhPvCFKWD+2914=;
        b=U+/qLdCdEl5igv9DkZIL2tJZADhIbF+o07z8SaYPvSVz3EZWjZKNX7gFaOIPEZBvri
         QPlzQ73uEClOelzWgJs/AeaSr87J8JyGnyOj9f8WF3zHMKIqKwYnQ41RVFEOhI2mfcs1
         EyvohZEbt8SPYME7INwDY8Imljsgkaus4PEN7SdZsRB76Q50tvYbfjIeO1JQ/prB/fu8
         +u4gonWqxjmMG4qHDbCdZCoGEaTCO9SzoF2vBnDMeopGq2rmzb3QWlBcLArE8Pmb6D65
         NBju5EnZJCxwtpJmXx6p4nMKaljB5bhjH+QGpZ1H8Yw4zIj7Q1Hke5bJQY85xT6FqnGm
         uQag==
X-Gm-Message-State: AB4q+uFOHXpnYG8v1My7XzlPBhmtfsyvyhgeUJzdR1HlSwg8x8G8midw
	zx3lWA3AET130NrNXbWcilum5JeEGsRmiHr09D/V1a1frHUAlcUDhoDA
X-Gm-Gg: AZFdTZeiFk7pel1jl5Z1m6zWvRe7q5oJ7ZTkmQVK4TZTp69bJnDnuaZg5hYpnFPbsy0
	brappdfSKaqynoRP/PzyaQ11ez0YL7pca0NMt2VXNPjgr1whOSLx8Ibl1gMC5XUCkAD5K56V0Dy
	yVxPN321cC1Vx8m8y3zwOK0CQdok7u1e8bbD8kL28x11FYYkGAi2exWcIRjX0q87rmlOm3pmt+K
	nKFyMDrqZDUdOHB3mW64+LoCq1cGbBZJ8TY4SgLo76W9CPo9VZdtCBnwnuOBQwxyWaPQoh2t9I4
	fJ9BJozXHdySezYPCnq/XYphGqbus2rcE3VyB8+80T9/QjaJlyJ46Axm6cFnywoGeVrFM37OmFZ
	q3H8VzUViBZVUHj4wQ0re1+We6T3/EiR91gXKSspKrNeM6KPUre1qusWTPW0OKCpTbz9d1tEBcn
	fxO6nRofZ9/I89NRvbBhDVA38pPj6M8ZpC59npq78pXLxt3FCTtNL+UP7wiUpLUkbYHOaESfqFK
	fOs5D43DcTtpK6YjkkIeH6PoGK1iWm7RMZYoFdwfgTIS1RgXmfgL0h5/t4gawRwcyGYLvMW3+0z
	52bqke+a2bN9+VYAaZcI+/lPM3Fvogw4BhSi3LgrbuBe/tM=
X-Received: by 2002:a05:7301:3d0f:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389e3d6a4b5mr78056eec.3.1796933305529;
        Thu, 10 Dec 2026 12:08:25 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e35bba78sm414717eec.25.2026.12.10.12.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:08:25 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bluetooth-next v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Fri, 11 Dec 2026 01:36:40 +0530
Message-ID: <20261210200640.24861-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203053310.7542-1-shindeswapnil028@gmail.com>
References: <20261203053310.7542-1-shindeswapnil028@gmail.com>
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

Gentle ping on this v3 patch.

Meanwhile, I tested the same change on Fedora (7.2.11) and after
upgrading Omarchy to 7.3.6 on RTL8723DE (0bda:b009 / 10ec:d723);
consecutive warm reboots recover consistently on both.

Let me know if anything needs adjusting.
