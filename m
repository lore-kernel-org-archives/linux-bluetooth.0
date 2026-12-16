Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446688;
	b=ojwIQ2WaR5iCnwQ3fyeK2Euub+AWQKlg5ywCqoCKCp0JzlYjYMefBUL9fWI+PokG3RMU
	 0AM0PRYv4oRBaHJcHHzNz8pOJtX5ndQFd7Ph/CvX0xdXpRo6a36CZDscyZRac8qrocbLU
	 878MGQYfpQwJJzqVcv5+WULzyM9GEDrqWdzJxUBYfl6iA/nMjFV2ZIqe2vUDpd+qo/hpV
	 r5C1E0tAU6qssMsFie/LpSSPMf31n3jhH6FlKMGqmhDYosHi0EPEvO/1VV1t+87b0FOiJ
	 Z4fkgoPn/I6NyYj4/hzO/ojxIzSDuKKYifc2pW9gBAisHLK7GcKK9Ujzt0E77JMT6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EsQ0sigOEKPUYx3yhWt1CJnKWdBjUlCtqbS+rTZm5nM=;
	b=ocyn3OzA1HLHeriGluM848Wkqb5LXWLcq9GoLNXYIodblD5GnmWG74g5y92rjr755Xrq
	 uExqWkrmaBsmf6b47MbeDiprncS62UaI/Z64i97v9So22RR7/vss73HltqB8kfnx/zrTJ
	 eYFAZDhsZd6XBTDVnjgiISyhucKwHzd3ZY5mLFTyu8dLOgSLU2QFMRlGbN4Tgpit6RGVK
	 hyJ1S+LgFN89fEv8lW8YjL91YZyq0zK/0WGcpK2dCEz0rX63/jGLzRLdUY406Sqs6aK44
	 rx8TMyBAZ4OCzDT14bSXYG8Hn4EJQjVXfs7A/zwWLR/IFdj26646QVdPe9XwUFnkwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/zvG+2+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65456606A320;
	Wed, 16 Dec 2026 18:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/zvG+2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569671F00936;
	Wed, 16 Dec 2026 18:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446688;
	bh=EsQ0sigOEKPUYx3yhWt1CJnKWdBjUlCtqbS+rTZm5nM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b/zvG+2+8S040WRrmw5vC+yLJN0bMf0IvMxA2dwuwuCSeCkwuGYhlUPZ1WXx0I+By
	 ILK/Mvtf6x6w2JKvVqnTxv/O9+kXE0f6OJJx/x/xhRqMr5I/dfD8MIXoaTfm2Q0G7Z
	 PUAElFVgX4W1nKtTmFz1DDgjlJt4zt36ESFnp6XW0W+uwGbJYznP5UqUtY5J/nqZdd
	 ffg119/tDJbx6dV5HKi7NIr5NjmnQITpa9d3i9puJvvV3pMRAFgAsl4yLvzTTtjC0x
	 FH/V4Jius5fm5cBzag4ZfRpMqt2Ou1XY/rT27RNx0w0iCp8r2LiAlEKlnE9Mf+JDhE
	 w+ZgT1cNCe0Eg==
Date: Wed, 16 Dec 2026 18:44:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Message-ID: <20261216-preset-alkalize-4de78c11741b@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-3-weihong.guan@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sQ5jbqH1/7B+Uc0d"
Content-Disposition: inline
In-Reply-To: <20261216135757.2179563-3-weihong.guan@gmail.com>

--sQ5jbqH1/7B+Uc0d
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

pw-bot: changes-requested
(cos of the vendor prefix)

--sQ5jbqH1/7B+Uc0d
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLcGwAKCRB4tDGHoIJi
0sZmAQDkjbTHDQn9tLjqMXTxJh7hIe0r//rMudkfvgY3XWeC1gEAm1Ap/kIwTnS9
Tent3RH+C56zkCUSr+4cvxDjwrSkkQw=
=Ygit
-----END PGP SIGNATURE-----

--sQ5jbqH1/7B+Uc0d--
