Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473193;
	b=367NAKfo44X9sA46A9ajwoeeSrc3zmlD+jAkba5r/wAEHhsfo2bAGOIzW8L0VFO5EvnH
	 z3C4IA+EuB+/U80SQueCGEGmpjBmdE5Zr2PkJAsLAayhMof4jDH36ILxfz4IqTm4GLW5S
	 s8odu4eHka1s8D6h4QTwhWo8xAAfZ4AHCYIabHkIUoO5Nv6P/E2BSgtfhX2SsR7fOZ5+w
	 g81EhPYSAw1RQLMGpz7OYAct9WggdZzbqOoQhkCqFrPAWbfvdW3vTXTazNKSqVp1gw/zV
	 7wgHeUErND/bQ9UxqFVVuMcMKU5RBMxjSdB0KJjgEZWil2Gi8oCPNjeUYaQ3Oz6HwkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
	b=XDo4snctshPM+L8wfpzjMcx9l78aQww1kzyXBVxVIJx4ZrHM35hGyyPPyr2am2pFXAVp
	 a4HezcEplem0dcP032X1T+a8m/OQMbyDj8MNI+DWSF7Cn0GATEl3iC1C4y9jijqcH7/dm
	 QHfc/WfTPtLK9blXhX1Ftbcn94IUmTr6oBgEt8W9yK6v5qlxPXAbkzUsF8HAhP7Oq6LyY
	 iOBSn8Kl5FnHpSBlLCqP7gxSsPrTe//sZnhhTGIrrdmwI/403wIGmAXlmtvdTEQG+1Wn6
	 7/vW6dw0/oJ032LPP1LNrErfKO7G6NHEAaayfAmmxorpFY/WaoR/tHbsWleZ+ZGQObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N4mEE3l/";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1429606A322
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1429606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4mEE3l/
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so539967eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473192; x=1798077992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=N4mEE3l/2zHNBXWkirhd4F2zjQvLCjW5096SQh1WkbGGqgZpy9skl5ZflBuu44VmY2
         6EdkDDaCE4vcnWAMD3TKGA7Zq8TxSL+W+eXsOlUChqVzspHKafUWA63ffYS+Ou5LbRF1
         2dl7jPdV0lVSk9BGnBE155YC25U8UwvUsm6x34MWD4rFgwrA+amtWcR69TX/5WvVdJWT
         +mm1BEy/VILTlua+6G0xfqCPnDDJrw0ZZYg33vpedzLFrgZujJ5o5pHN1fwW55RncRaj
         IjXEDimAS+932FWUO45pf/EAWfbYeyEcK5DxUC10KQfwsZrdQk4l2SCivW6oygzN30W6
         1CYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473192; x=1798077992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=mxm6tm2Y6LOg8ZJl5U7hbHPvKK3Ee4bVB0aH1cGeVO+NZL5/dOEhcVTOUW7OPCopnm
         41nE8tQo+qmExblqhIc2fr6NsZEdbSrJMK44n66eyr6+4InuyS0/rQnhLJ2B9JGA7cMz
         iKENIPrgt4LZWIZcW7Rz5mfrUHtIBSMovTNRqZy9aYhsd0sVGZh8Iyn42m/sBWC5RGDr
         2HWkbYlcLWXzTRCo21HcH5cC4zrnMJ0nMF4Mw6sR4T9+AYkXInzqsJ9J7dDMZu8dxCxh
         qG0TqM91kTzMhfS7UhwuC25PC9gcjeu0c7KgQsCGvBSACwDH1OhGy177TyeJCUcHsRE4
         lZXw==
X-Forwarded-Encrypted: i=1; AL+hErEglawnWDjqyQI+Ez+VxyWrrkNhLPamdFSUx9oGUwVBjlWs3+kodbQNWZ50yHQoTsQX4ZDy7l5IRSgwRN5UY/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwvyIkc2s62H8dfeH8th9SD2FyLMndCoJwJkQTeGOe20hgywph
	x30UnC2zAMfKCzNz6+/y6hDbuaX9UGefRjiWLQHFREbM5ELqEniuLFGa
X-Gm-Gg: AZFdTZePWCeR/6syAHOTQLI2w1WkVnS3QOB3vY5CUOPVIopPCOhxuJkTR5/lGRknSMR
	E1p/3lqjFM1uo+Jc4E5ALU2KoT/gMi72otaB94DqPA8vO1ISrV55RGq8qeK9OQdqkoiBD81vj7P
	XIb8iXu/jYYvA98A5NJPOoIctVqKMtmR7MNd8SKM4Uqz62E1tWyD6oT+GDyNyvWuyzSmWDcVa+V
	zFKEp57d4zFUTr+RjvF6bs0qgstmr08NuFl9CK/e+UrGkiFLr0mlrtUkeu5djbo0vYLXvno+Vyw
	tfVm3Iao0t+A39PWBDx+1TA2dH/QkoCSC4qRwFXDPwYhO0B9F/q9RvF3aYopxs7RX7SLyateV/0
	hrfJNLE36obwpJrCJ5VBYdHDz7MAM4DeWatNtUlvVyVy50nLMrgSNPZmpFVTAj2EQTN4Eb5mIYo
	nnSQaCbUQllgGg1RboabjlAGV90crZSra2Of83BSqVwxB4Nh5/aIQtOhKWt7l4PJwVeNZ9qg8qt
	xYVEJQwggkIzovHq6KvW89q1AUqrBO0lGHW4rrNpbg2Hqr8kXM6dq/lxWCOsfqIBicNzXT+dVSo
	XEAu9I5E23uXNkmp0brPhQRTAUbsw8MpMRN05MmZFhie2a4gzVVQD76IGzr+rbF7pp8S0DlHxqQ
	Fqq4XGok/vitJ0I+4ENVS
X-Received: by 2002:a05:7300:4347:b0:386:8d2:929b with SMTP id 5a478bee46e88-38a72620864mr291733eec.23.1797473191935;
        Wed, 16 Dec 2026 18:06:31 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm15762476eec.12.2026.12.16.18.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:06:30 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Thu, 17 Dec 2026 02:06:06 +0000
Message-ID: <20261217020610.2225085-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216-scotch-richness-b5003fe6564e@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com> <20261216135757.2179563-2-weihong.guan@gmail.com> <20261216-scotch-richness-b5003fe6564e@spud>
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

On Wed, Dec 16, 2026 at 06:44:43PM +0000, Conor Dooley wrote:
> Compatibles should be for the company, not the brand.
> Company appears to be called "Gedu Information Technology (Shanghai)"
> not GEDU Tech.
> We typically use the website url for compatibles in these kinds of
> situations, so this would become "nanoland,.*"

Thanks, that makes sense. The website is nanocode.cn, so I take it you
mean "nanocode,.*"? Then v2 would have:

  "^nanocode,.*":
    description: <registered English name> (YourLand)

with the company's exact registered name, which I'm checking with them.
2/4 and 4/4 change accordingly: "nanocode,codebook" as the board
compatible and rk3588-nanocode-codebook.dts; the model string stays
"YourLand CodeBook", as that is the product's name.

I'll wait for the rest of the review before sending v2.

Thanks,
Weihong
