Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907431;
	b=oN9x4Fprni2ciVokLN3I6XA1Gjm2+AC6oTScI2UB2yI8tWdFD+kGlQKyHRppp+LO/bF2
	 QlJaeraJ/lLK3yvBgbX2AweoqnqaXCjL/3OQ/Nuq8sA9q62s1DRDqqcFR8Y8147G6Vtp1
	 9PVq5xPKDM6UU5ePtIsl1yoQInpEHAmDWEELLsFY4UKPb2teuujn06R8/Qucjm3oTLpNG
	 n+0Z+juTLZxalgfavMyCDnxsv3S8DuByJVo+BLnRfoBGm+ed8fflECATf3D8PfP9DQ8AJ
	 oSh+Nc2iK8D3Vintw4Sln4Kocl4xa5/ZpjHk1uU4w5XjD/eMVD/N0tKpLzvMeW7bIrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vzd9EtK3Ton2BeQEJ5OmTBgUkO/BV5rAdrIVpale5cM=;
	b=C1Ig9gsUuauUkX3BLgJsqWKsDimA4HPwmGBdi8bCeuECoV6V1W3K8kdpmu+aCs8Yw9Bw
	 K37MzoUY+vBoavpHB3udn2580bj8+zdaK1jZigoJfVehyK1HLSkZwvdSDw/YdFzVELbsY
	 qGkfM9WmDSssuPatDFUSEKaJqpugcEKs1jjX4Az65vKwl1zVmNnobJA1Pccu7xcvrljKX
	 hJAJi0aKo/Xe9No7daCBsNZSypXLe7cDujScgCnVmBcd2bD/ufHOjNc+s9sCavwzGx+8c
	 o+Vt7WgWk4NOtlHtEdo6+hGRzeDYMiZo6mRHB1W2ALmvgGn46oCQ58myMlpmpPxAgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0iCCuvj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E506606A31F;
	Sat,  2 Jan 2027 16:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0iCCuvj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091771F000D2;
	Sat,  2 Jan 2027 16:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907431;
	bh=vzd9EtK3Ton2BeQEJ5OmTBgUkO/BV5rAdrIVpale5cM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G0iCCuvj4cJqSanaHNdoXzJ+5n/K+p21sKG3pDuuLRzc3KuK/1L3hOfyFfcTehB4X
	 U1ezPREwZWGTqkI2Rxc+ZBG9pkr6T8CvqBQptp0EPaxb54Zuman9kkk6CdtgprYleU
	 0LQCkqBKEwqoB9xurXfpGSJbj5oJzJIRUy/9aMkzg74Jdlf5XLJW8N8aJR310DMp8D
	 MNM/lmoUl2rYvzh/El3MAVn7mzy+g3/uEWNNvVIQGR8WpKEEELPXWJtQGD7UeFSokG
	 LAy3rL3U4PVMLEa/us+zs51gVhEW7P24mQ1UBrmqgDWzq8g7/fUPnJHTxXK5PCJK9y
	 uih3WceFPVR0g==
From: Sasha Levin <sashal@kernel.org>
To: Yun Wang <arsenova@a7snv.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	ZhaoJinming <zhaojinming@uniontech.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.6.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Date: Sat,  2 Jan 2027 11:30:07 -0500
Message-ID: <2027-01-01-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101125030.3405472-1-arsenova@a7snv.com>
References: <20270101125030.3405472-1-arsenova@a7snv.com>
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

On Fri, Jan 01, 2027 at 12:50:41PM +0000, Yun Wang wrote:
> These are the backports for 6.6.y, on top of 6.6.167. v3 fixes the race
> in patch 3 that Sashiko found [1].

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
