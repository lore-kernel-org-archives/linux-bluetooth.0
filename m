Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332520;
	b=oafNrcCS6X/Ymqq2paSOgmfyGiR/xV7ayZ5R/AYTcgmO0ky5cs71gFcS6h6BPlO8vURn
	 uBZa+tB5V0UjEV3yjKS19aXFM1YPUTpXZRAeYbkNv9bfrMKCwr35vRuW4b4Sb+GPYvcxe
	 +4/zF6LmynOTx2PRyr+HXwITawxftsJMpwpl9vddrQrJbUvwzLeAda7wh0U/I56tRSQdI
	 omg0pWdDcKx1qcxPDURl3/LlIxevm4IsFPr2jjwp0V5NxqJJ1QgFKYdVu7vE2jjsvZytx
	 TGUIYTxMLX4/bJipbf5791AMX5QaB2lQpwNnDX2u3TFiegsCSIvcdzfQ/LswR2/bDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FjTK0GcfCZiwwApLKykTooxUDKifExjxaSuUlo9zu/o=;
	b=olM/C3svf9KO0JhsSn6lXJP2sHjjgr1oc6FZgJalue4MtsMOwmJHXHTOOe3iI845zJlH
	 +S/fqQHo+Mn6Abvd9RKDZYojIjzl8q2yRr6iRbAvQXxJTPpB1Ml3d6ThCcp5J+9WC6Vp4
	 t2kei1Q48r+14O6MJjUf8v6haWC5ngfFyoO14fJGbepqWQ4iXf8RC2gTSfQHqBpXfQOmO
	 3wh19GBLKEWUJ34M/v94onGGP9ng6vv1eEHaTdabTawdnAddoxj1/lXlzZ/tnmDnphAVe
	 ff3PIDAIJmff6PgXuzkL1TkagwVNHkc7ySzPEVzRBmUDNKdyEecvLUMCS/RtXo0PEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLZBB1yd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EFF606A31A;
	Sun, 27 Dec 2026 00:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLZBB1yd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666AC1F000DA;
	Sun, 27 Dec 2026 00:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332520;
	bh=FjTK0GcfCZiwwApLKykTooxUDKifExjxaSuUlo9zu/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YLZBB1ydOvJCxh2CAczeICfIfwWUUFq05aclglzWyOTrPxgO3gUnxvgLklmHb+8xQ
	 GhehoFMsnoYTOqzQy1rJDtQflV7dVYEVrz/joKWGGC/WUJv7WqDtBPlTX3CnPJQms0
	 yvpw/lmuA3ma3LOKI5RYGXOTmSXqs/duStxfo1EjAxofaaSqqdqe2jbvHXF3EjKy4B
	 U7RmF50/8u3u1G/bPyUUl+ErGC1IuWJZzlGugLToJQSc2GB7g96Amu2WPYEMbodTPn
	 6FxmusaqzPVzbkRTx7vh7f4xvMVGrlcUmWEasPZgcX5/7k7uPZ32lmdksz1rOlz4DE
	 HbHZazCixKH9A==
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
	Zhao Li <enderaoelyther@gmail.com>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.12.y v2 0/5] Bluetooth: hci_serdev: fix hang when unbinding during setup
Date: Sat, 26 Dec 2026 19:48:26 -0500
Message-ID: <2026-12-26-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226112640.1319452-1-arsenova@a7snv.com>
References: <20261226112640.1319452-1-arsenova@a7snv.com>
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

On Sat, Dec 26, 2026 at 11:26:49AM +0000, Yun Wang wrote:
> These are the backports for 6.12.y, on top of 6.12.123.

I'm not taking the three v2 series yet, and not because of your
backports.

ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with transmit
work"), patch 3 for 6.12, makes hci_uart_flush() wait for write_work
before it discards the UART buffer. On hci_nokia that work can sleep in
nokia_dequeue() with no deadline, so an HCI close or reset can block.
Mainline has the same code. This is from reading it, not reproduced.

Luiz, Marcel, Bartosz: is that wait fine for hci_nokia?

Also, sashiko found a race in patch 3 of the 6.6 and 6.1 series [1].

[1] https://lore.kernel.org/all/sashiko-outbox-288864@kernel.org/

-- 
Thanks,
Sasha
