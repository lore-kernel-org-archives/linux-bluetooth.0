Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330023;
	b=eDwTsHP0N+KY3If1m8r9huX4Dq1ryZLNmQOekVYRy8IxgCQtXjqONBAXeGFxY8yw11xe
	 TrIlu3Uluh3X5TyZm7nrJhJ2hZt+vWotpuXIQDaCTcw/hsTa/gAKZhru4ZRzG3iL+ODwi
	 GborChZoex5Al/sQ7m/+BZm1wYNFkTB3elmaLA1TqtPS838wkX3yKudnqW9DZftCgAcep
	 tqXo+QzgNN+gxsMZNXQGfLB5gScYmmzXlS6DQsJ9iw3c5RgnxTsFocQL0D7GLH+34T9Xo
	 HUhrVpqab/ej8Om/y7WchD/X4RbqduEnwISk5Fo9HKU5PSRH5Qe4jxt/eGdkQVULNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330023;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=876ukdughoQXmqMrEigTu6IVhE5y4GQSASycI7K9BHQ=;
	b=xz/vHC4Iy1ic1TOfHYVdVtTfGUft9AL9sz++XRabYzWthGDTPFlsYSdA/L7FWu3q06Ys
	 CQWv3tbj9HoxbS9JGZKkZzCCrPTGKPHBs85K7mPKJuFDiQU2rXuXF8zK9UIcAeOCsNrbD
	 IQ1S1TiGW4huNvlxLniyjEaW+o0db8x5qQH7m8oI+2zhzuFodhmjqL1tKvEfTxcKugqYq
	 P8NhoK1Hu/md+pqfAW4DNNzRjx8wUbl17xMOQaYx8Ju3m0PTpcRZSBu9aXl/aQpwusf+g
	 wsRBcvDULYOAllb2OFvr3tinrgrsfJN1MWtWDZ2KN0KcklwIemj9aXgPjKPXwVi2jDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IrG/Mpsi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2B677606A31D;
	Tue, 15 Dec 2026 10:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrG/Mpsi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 30B741F01564;
	Tue, 15 Dec 2026 10:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330023;
	bh=876ukdughoQXmqMrEigTu6IVhE5y4GQSASycI7K9BHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IrG/MpsiQmD9btk70keGvOUPkz51rpNaBtcefVf0QqLWplmzNJU9aMX3YlzX8+lpC
	 RyVz+9I+w+yBt+0Gs2usTVfxXObtudNxd6s1Dlitb7C1LnJ2qxRvYs7cfylJjysEaM
	 8TOehe2BIrvP2GU4giMy1P59f/+91BrfMOm84xZLp6shMkqeePXczqvGVSTx0w1l3n
	 YHz7+IL+JNyc5TAU2sJ9qCVKw6rDOVdyPFBmTlNJTqFzZbO9ckharkWP7q/+k6prKw
	 T4eSKgOcdpCAPWE7PX+/55Ob/g1jFlXl9kJ1c1QLvjWYxLYN+w9e0mlxLRG1D6mh7b
	 4Cy97LrdJ9NHA==
Date: Tue, 15 Dec 2026 11:20:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Timo =?utf-8?B?S8O2bm5lY2tl?= <mo@mowerk.net>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>, Majid Hajiheidari <majidhhdri@gmail.com>, 
	linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Bluetooth: hci_qca: WCN3950: Drop baudrate change
 vendor event
Message-ID: <mrxntm577zpy73kbmmq2zgrraotk5thj2xbraxjvj4nreplevf@qst5saziaz64>
References: <20261214170334.2009473-1-mo@mowerk.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214170334.2009473-1-mo@mowerk.net>

On Mon, Dec 14, 2026 at 06:03:34PM +0100, Timo Könnecke wrote:
> The WCN3950 sends the vendor event for the baudrate change late, and it
> is taken as the answer to the last firmware segment:
> 
>   Bluetooth: hci0: QCA TLV response size mismatch
> 
> Drop it in qca_recv_event() and wait for it in qca_set_speed() on the
> WCN3950, as already done for WCN3990, WCN6750, WCN6855 and WCN7850.
> 
> The problem was found and the fix written with an AI coding assistant
> (Claude).
>

You don't need this in the commit message.

> Fixes: d5712c511cb3 ("Bluetooth: qca: add WCN3950 support")
> Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout
> Signed-off-by: Timo Könnecke <mo@mowerk.net>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
