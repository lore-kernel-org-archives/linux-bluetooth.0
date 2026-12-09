Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803447;
	b=Nkr3UOCiMOg+cDYXYZrub5z3u5XlL6mdjcLkYzSPlNhRRd6EA50psIhAu5gh9is2aR8X
	 Wl0Pj/L3mg8Pa9EBk97bd2mCkyqHmXzVQ3xbnreqmPxsiaCBL+HMEwPpfrorvb54TrB+W
	 BPLWVu9dgkK4bsK7DzpUgYA5Wd1FctMoa1tJskEo183fcK90zYj8rfox4oEFm/w1EltEh
	 bhsMxCo/evXnzSBcYqckBS3BvNK6g8SQQEwNgR/oxZOZ4RecqrTacNWO3q2syBUVbxQ1n
	 rdzpu+m54cNZi9jYyDRKzXvGeTeodxpqoV3RxIEMaze1jsiKS9OSrL05IaXsPVsZ1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hLAJqWl9HYmdMGc+0j3j6P18c3Jpf7kMXSBZR7LVIcQ=;
	b=uOPJy3dpGx0eEWkCnAbNFDTr8tccapRaDR5LTNT043YqZqPdUJJZJsSolfaW/YQbpi22
	 LjEQlC6DchuxAiu7k+KFIZXW4IrC8wuKtihyw3aovrkQcBO6i42+qzC4cTiG0hoj1lMIh
	 cd2HiljJTidesrDlRmjXBUaVJfVnKLApFzmF6cV8YQwNzsbJRYTAXJfIADr86pzfC3CYx
	 ejN+cMoZkPb1ApY/4AhCNvY/iDeJq4swzMr/3/j1bEdVq83tF1eOIZT+s2UQFUfYBkwWd
	 7+SGzLscxYFxbru6DocONA7rLusXra2yDps5WyiaBG70nZsfyB9KVo5NUZaPR04ke3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8jC3Bp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50EF606A31D;
	Wed,  9 Dec 2026 08:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8jC3Bp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979881F0092B;
	Wed,  9 Dec 2026 08:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803447;
	bh=hLAJqWl9HYmdMGc+0j3j6P18c3Jpf7kMXSBZR7LVIcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J8jC3Bp6CPMkhv3yPY3Ynjx52XNszrbU8xa/yXQZsIC/AIYBNMmbeX1FlAbXDk9AA
	 /sodbUqGNwLXk7sast7nvfBiQsnn74/lQf08Y0/Ga3V+1bKhdMBE602g9Fwd/E5+dk
	 PEmDr28tMMwoqFdODkNmyvP19Xlk/xUju6J34/Oq+3J6dguw6hM/aP6UbeLHgXylVZ
	 o7gtGuj2zGhVnF8IthVzp3hpwKy5FkJxBDZilfPRpmlYLWRqiZBdLZAcLeeN1yqbqs
	 DLjZ7hP6bA7BZwXNKZ8rcMTU/s67J5AtLJuKtcXobeRJk/+H1h/UM3ssBurzQ2bRnd
	 TVWIpBU291VLA==
Date: Wed, 9 Dec 2026 09:04:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-bluetooth@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Balakrishna Godavarthi <quic_bgodavar@quicinc.com>, Rocky Liao <quic_rjliao@quicinc.com>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861
 fallback
Message-ID: <20261209-manipulative-cinnamon-lizard-0afd8c@quoll>
References: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>

On Mon, Dec 07, 2026 at 01:22:22PM +0800, Qianhui Xu wrote:
> WCN7861 runs the WCN7850 UART protocol and needs the same regulators, so
> boards list it as a fallback pair and the driver needs no new match entry.
> firmware-name is mandatory for that pair: without it the driver would pick
> the WCN7850 default images qca/hmtbtfw%02x.tlv and qca/hmtnv%02x.bin.
> 
> dt_binding_check passes on qcom,wcn7850-bt.yaml, and the pairing shows up
> in the example.

Same comments as before. Why are you adding to commit msg obvious build
commands? Can you send code without building it? No, you cannot.

Best regards,
Krzysztof

