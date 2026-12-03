Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320405;
	b=tal92qrXxmgyVX8ymOpZRFzPQrj9JY+QxZwBGzfc7beANS8EdWX6Qa4mt//avoheVDE0
	 sojzW6HvUlMyVHDzWvzmfOy25xPSIkLdp7v6GShorCKbbNeSsor2Zf9LUnn6NRUtndHGj
	 HGnF7K1h2RatcUvYPnpGZj/q2/Crxoc1NHdr2RIujapqihBSwqT7WQQW6RvD6Ey2Fvx8w
	 phcalbVk5siPD5NcxeR3+FyEjhGUIU9GVvRt95JP3RnsvbIXw8c7cTR+6HG8TAbSFCSQu
	 Ey7EAb68QKtpTtna+2h2QR305d0zzIi7C7J6ww92ssjEOy5UQ5bw9DcKIgnHcWT8VzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d6IqKym1Ik/5pz/PcZkotcf/Gf5NT8I/j0rRCtCVRSM=;
	b=A6RvXLjPhZnSP7RCB9vf5jOWGb5qD0Mkzxm1IPVmh0/b9LUTnhdpnY2uBbeF/ZYoAbEj
	 2xh2iW44SXcM7vcfNrBmlIMZ7tuLIrH5MhBz2aIYMuvtL0uOJjX9Jjj4uWCksI5Faz+/c
	 Rzq3Ja1NiSasarkmlv040DSB+VeSgLxZNc9Ry87MxatFEa3JKqem3BfH/NaOq9kZtTipK
	 RdFF9vUTn01k3tzYNT5Ygv0IiWq1HIWTBYNWm258UZYej+99BDJaBZXdK+u8+OpXFtJUs
	 ZyTLXwSOD8PdevGBeEmeO/iSw6ZB2pOkXcenqL06k0K+QF4p3UwgAd1mywjwGwmmQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp7xoX8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E052606A32C;
	Thu,  3 Dec 2026 17:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp7xoX8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5F01F00893;
	Thu,  3 Dec 2026 17:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320405;
	bh=d6IqKym1Ik/5pz/PcZkotcf/Gf5NT8I/j0rRCtCVRSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lp7xoX8rLZeYvTXOAeFQByNfh5FEXC325stGxHw+0WFRAgN725/P96HX076I63+C6
	 Ly524YCBRjgUt6ho99WQzwNEq2w/hG5U474N7PwcJjPfCIzFBm8YcZEe86ii1cRdm+
	 GJAuh0Clo5omfVIurXlcBukuRXrWaIMo156lRXcva78bvq+yUH1o5VjG6kFbUZ1Ta8
	 Dal4HUyp1ah+CmeyWhgGHUQIScafkuqJBQcJ3qr1eotZ7C2x3XG1MGvl83lZnNQTGN
	 th9Kl/yfOPByIpkn18q1QTlDbNOMtTD/WWVMCrlIVKcrI34xo9Sa6YIx4H+Zx8Q/w6
	 bTDO+ZhmJTZeg==
From: Sasha Levin <sashal@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Ajay KV <ajay.k.v@intel.com>,
	Kiran K <kiran.k@intel.com>,
	Rosen Penev <rosenp@gmail.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-bluetooth@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
Date: Thu,  3 Dec 2026 12:53:22 -0500
Message-ID: <20261203175322.4123696-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrote:
>Can you give some more context so I can try enabling it in our CI to
>avoid committing new code with this problem. (No need to respin just
>want a lead to enable this sort of errors in our CI).

It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends on
that and defaults to y, and drivers/bluetooth and net/bluetooth already
have CONTEXT_ANALYSIS := y in their Makefiles. They're warnings unless
CONFIG_WERROR is set.

--
Thanks,
Sasha
