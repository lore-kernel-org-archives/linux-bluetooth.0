Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978836;
	b=HG24pDILWJj4sbLF1bi+7D4m/w/btXZk93qPhWWH0gC5TNIredZWr4HxiFQaNCAp7W4H
	 6Eo/0umVCpXjabnlH/edWGjGbJ8v359+Dg2tTNHJvAW7eBkYBexONhaphPsgx1+b0t/57
	 /JcSuUyZqI8bxUexadZRxH8vFjopr68bKtDm67Y1kwHGVeXoJ4OzCxOX2UnI5kyjSF/rq
	 9OINyB1CjCBv2adgXetZDGWwuZAxmKnEda7W8nwgdyldzRbvL/3J6Q3/APjmuEvoVw6nZ
	 8UsLS2uqSApXE4ti3i2vZFA2++edlFHGwjJgE98eXTW7Y27JAH7dFLrlF5msJEHWTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SJIYwtJeL5hg3Px0iwp4cRSv2HV/gb3LduSy2Jom9ZU=;
	b=lv65XEMscROjRXLc2yj4CjzuMDiGmo6aBK+OpHKgWyhTr42mvBJaSQF2Q4RrU4mm3qgQ
	 32ApSqFzamrhhXCkZmo3XeU8+2+rLcQ/JOEHQbtb9EeA9MaUPW+SFXgltw8AQW3Hhn5xT
	 U/V0qD95rK3kLNTOeni/vOYyLV6bNFn59b2t2UnjpFJmtfBq6IV1a85CaUvgH2mGIqe92
	 jupN+4ZwJq9lOTUWsE4a7cdU1/VQOaHLaDZ6hzeCa7To5xGGayuD69IeiHdfQz9fVmejg
	 ev/IwcE3Ioq+2ZNVgO7HdqQwUF+eqyD9Db+lEoBdkKr3Is2SZf3niuZb8ep/yW7oy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFfox7N7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA389606A329;
	Sun, 29 Nov 2026 19:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFfox7N7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0831F00897;
	Sun, 29 Nov 2026 19:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978836;
	bh=SJIYwtJeL5hg3Px0iwp4cRSv2HV/gb3LduSy2Jom9ZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GFfox7N7TjPpqQ1jgwQwTeELXobAx/2Pim0xB9bJA/PW/9/qc9hmf2Vj8Hk0lCBrt
	 5KV2H/QZ7DebOR1WXDB5fwmfjv4XOw6vfxfq6Bz5pCUt6J/L/PzmSRZUVTjHDP1D29
	 nhGd59VoPFKpBhq2TwlG+LsVtU3hHrQroSx67/EjC/8UUZLpO9QLas8rWiTBKpy+p5
	 rLzMl3ISTUbB59PMtxDWSIV/MdStY5E6TrkyO3/p4LBtMRx9DEb1XI0DDC0clrySen
	 dMq6iaRP4Mq/1nlQTD02aUE7imVMDo1NGKJ49WYyMV9PfZab9DmqN/+GrTI3uK1+Qc
	 fSTMmbsRKRtkg==
From: Sasha Levin <sashal@kernel.org>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
	"metatron320@yahoo.com" <metatron320@yahoo.com>
Subject: Re: [REGRESSION] 6.1.191+: list_del corruption in hci_chan_del from l2cap_chan_destroy
Date: Sun, 29 Nov 2026 13:59:52 -0500
Message-ID: <2026-11-28-1-daily-reply-0025@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <505718284.984961.1795905405648@mail.yahoo.com>
References: <505718284.984961.1795905405648@mail.yahoo.com>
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

> Please either backport ab4eedb790ca (and its follow-ups) to 6.1.y or revert 967473b1e8bb. The same crash has also been reported on Debian's 6.1.192 kernel.

ab4eedb790ca and its follow-ups are queued for the next 6.1 release, so
no revert of 967473b1e8bb is needed, thanks.

-- 
Thanks,
Sasha
