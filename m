Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084590;
	b=14nbm8qpUIZ6IbLI3stdLqHY74sJ7wOebFlmevJZm2E/zoRmXVzKFgnzs8SboyWGGWKJ
	 Qm/mn4hwyhG5mBT+snqZm3DhjHmaeRdU2iO35i1d5UxIp/7vIvMxFp3rQ6mLGjS8cjRC/
	 SCIX1gU8YnOQtDrumZ/bRbsGJWTd6keyF9T0nIgtGs2bVmJInIFrAwpIHFJA9+pgAFpcd
	 dz0VjolR2dejBClFAeRu8djNf1Xgkfpwu2jrBWoawgI1jG2h4by/vu3knD5qO6eTfWwvX
	 fNR+x4me9TDWlbGmwgE7HbuELlF/xFWJFBranKbv3kB2N5aSfRoSJAvJg4MAQuZBOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084590;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lwMA8o/Ai6TT1/89GL/lXHqp4IMO2rc0XZOmCVIGNJo=;
	b=bCyhbcXTKSXtMyUYbhU5IZFnWbUTYGVhRyyHViO4fXwrIQQki1/6juDPuY7HNrsNeJ9n
	 oz05f/iklk/k4G3EZ3a8mwOkYLSN8wk3nHYJ6QFiUA5ngnfggmuwJY1Ccdji7ZlWsvC78
	 XizRABGMFLZmh3umIlqvoqmuR5EF0hzGWUIreT+s+ViIExccrKGdaT+vfJ6PloPw74Vw6
	 sd4NEnhZyH342RqkFwIrvk60c7E0sO4qBQt6WxzegPhUbaCmm22DjMI1kDe/6y5g9GI1k
	 WkOPhfg3WPyc7gYGtaAy9RUr8R5eyFVMBdY+9H42mdUVG9rYOTuYYAbzlZudHeSm+Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MUbWJzI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CA5606A31A;
	Tue,  1 Dec 2026 00:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUbWJzI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C712D1F000C1;
	Tue,  1 Dec 2026 00:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796084590;
	bh=lwMA8o/Ai6TT1/89GL/lXHqp4IMO2rc0XZOmCVIGNJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MUbWJzI/FiTJ3570ShbQCy1Y8nKu0jEO3rxSr7pmTdHYGTU0Lr6e40s392P9XQgcq
	 AXXrMQacKP6itYug3HBWvy3Dkcm2Mr3EEx4RY72UBUw7gdAkNnAhBrdTsyNMLqUKAd
	 6zPFEXuK+qmJ8bbDdP3jZu03y0rZWUiqASpSmJyJCYwocnYhxzBxE0YHY19SODrtcK
	 ZVwHeSRazwP+qTACgB2YI1EI+J3iaV8pqjwjziRzg6oy9/YK0IeQHIoXEVVVwrqOie
	 2c9arTx98MfbjJ/MClRqpaxd58IAj0PKez9anUoe0fxIsOuACgFOCqaqU7SzAc4PG0
	 KqhfMRMQKEuQg==
Date: Mon, 30 Nov 2026 16:23:08 -0800
From: Drew Fustini <fustini@kernel.org>
To: Thomas Gerner <thomas.gerner@muenchen-mail.de>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/2] riscv: dts: thead: Bluetooth: Enable bt on
 BeagleV-Ahead
Message-ID: <aw4TbNLItFte46sC@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <20261130152100.164892-3-thomas.gerner@muenchen-mail.de>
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
In-Reply-To: <20261130152100.164892-3-thomas.gerner@muenchen-mail.de>

On Mon, Nov 30, 2026 at 04:20:51PM +0100, Thomas Gerner wrote:
> On the BeagleV-Ahead the bluetooth module of the Ampak AP6203BM is
> identified by the btbcm driver as BCM4362A2. The module is connected by
> UART4, several gpio pins and an I2S interface. The I2S is not yet
> used as there is no driver. It may be added in a later patch.
> 
> Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
> ---
> Changes in v3:
>  - fix some spaces and tabs found by checkpatch
>  - As suggested by Drew Fustini use regulator names from the board schema
>  - Use regulator properties which fits to the board schema
> 
> Changes in v2:
>  - use default pinctrl definition for bluetooth in and out pins
> 
>  .../boot/dts/thead/th1520-beaglev-ahead.dts   | 84 +++++++++++++++++++
>  1 file changed, 84 insertions(+)

Reviewed-by: Drew Fustini <fustini@kernel.org>

Thanks,
Drew
